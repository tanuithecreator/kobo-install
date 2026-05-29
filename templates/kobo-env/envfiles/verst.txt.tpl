###############################################################################
# Verst Forms — AI Insights configuration                                     #
# Fork-only env overlay. Upstream Kobo does not consume any of these vars.    #
#                                                                             #
# All values default to safe/off; the kpi image still boots without them.     #
# Flip AI_INSIGHTS_ENABLED + AI_INSIGHTS_PROVIDER once an Anthropic key       #
# is provisioned and a zero-retention agreement is in place.                  #
###############################################################################

# Master flag. When False the export-type dropdown hides "AI Insights" and
# the serializer rejects type=ai_insights with a 400.
AI_INSIGHTS_ENABLED=False

# Which client implementation to use.
#   mock      — canned payload, no network call. Safe for dev/CI.
#   anthropic — real Anthropic Claude API call. Requires ANTHROPIC_API_KEY.
AI_INSIGHTS_PROVIDER=mock

# Model id passed to the Anthropic SDK when provider=anthropic.
# Leave blank to inherit the in-code default (claude-sonnet-4-6).
# Override examples:
#   claude-opus-4-7              — highest quality, ~5x the cost of Sonnet
#   claude-sonnet-4-6            — default; right balance of quality + cost
#   claude-haiku-4-5-20251001    — cost-floor pilots; quality drops noticeably
AI_INSIGHTS_MODEL=

# Anthropic API key. Never commit a real value. Prefer setting this via the
# orchestrator's secret store (AWS Secrets Manager, Kubernetes secret, etc.)
# and referencing it here. The kpi admin UI exposes ANTHROPIC_API_KEY_OVERRIDE
# in Constance for ops convenience — that override wins when both are set.
ANTHROPIC_API_KEY=

# Hard cap on the stratified raw-row sample sent to Anthropic when the
# per-export opt-in toggle is on. Default 500 matches the in-code cap.
AI_INSIGHTS_RAW_SAMPLE_MAX=500

# Token budget guard. If the assembled payload exceeds this, the client drops
# the raw sample and falls back to schema+aggregates only, flagging the
# rendered artifact with `truncated_for_token_budget: true`.
AI_INSIGHTS_TOKEN_BUDGET=150000
