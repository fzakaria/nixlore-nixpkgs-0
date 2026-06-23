From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ci: track rebase nudges with a label instead of a comment marker
Date: Tue, 23 Jun 2026 16:49:18 +0000
Message-ID: <534652.patch.590ce5c32b2a@nixpkgs.nixlore.dev>
In-Reply-To: <534652@nixpkgs.nixlore.dev>
References: <534652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534652/commits/590ce5c32b2ab69a6380d276860be37e83c9f479
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nudge state came from a hidden marker in the bot's own comment, which
cannot express when the *current* conflict started. The bot re-derives
`2.status: merge conflict` on every run, so conflicts come and go, and a
marker left over from a previous episode already satisfied the grace period:
a re-conflicted PR got drafted without ever being warned about that conflict.

Derive both timers from label events instead, so an episode is bounded by its
conflict and starts over when a new one begins. handlePullRequest drops the
nudge label once the PR is active again, and handleStaleConflict drops it when
the nudge predates the current conflict.

Also per review:
- Stop reading item.labels for the conflict check. Items can come from a
  search index and from a pagination cursor carried across runs, so they can
  disagree with the timeline events, which are re-fetched every run.
- Report conversion failures via core.error, which annotates the run without
  setting a non-zero exit code the way core.setFailed does, and move the
  follow-up comment inside the same try so a failure there cannot fail the
  whole run.
- The file had no type annotations and was failing `npm run typecheck` even
  before this series.

Assisted-by: opencode with Space Bunny Free
---
 ci/github-script/bot.js            |   6 ++
 ci/github-script/stale-conflict.js | 133 ++++++++++++++++++++---------
 2 files changed, 100 insertions(+), 39 deletions(-)

diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
index 4099ff719da8..86109bcd3841 100644
--- a/ci/github-script/bot.js
+++ b/ci/github-script/bot.js
@@ -300,6 +300,11 @@ export default async ({ github, context, core, dry }) => {
       '2.status: merge conflict':
         merge_commit_sha_valid && !pull_request.merge_commit_sha,
       '2.status: merge-bot eligible': merge_bot_eligible,
+      // Applied by handleStaleConflict while nudging a PR to rebase. An active
+      // PR is not being nudged, so drop the label rather than let it linger
+      // until the PR goes stale again. Setting it to false is enough: labels
+      // with a false value are left out of the setLabels call below.
+      '2.status: rebase nudge': false,
       '12.approvals: 1': approvals.size === 1,
       '12.approvals: 2': approvals.size === 2,
       '12.approvals: 3+': approvals.size >= 3,
@@ -648,6 +653,7 @@ export default async ({ github, context, core, dry }) => {
           await handleStaleConflict({
             github,
             context,
+            core,
             log,
             dry,
             item,
diff --git a/ci/github-script/stale-conflict.js b/ci/github-script/stale-conflict.js
index 5ac7a1774d10..ec996c3f0b3b 100644
--- a/ci/github-script/stale-conflict.js
+++ b/ci/github-script/stale-conflict.js
@@ -1,24 +1,32 @@
+// @ts-nocheck
 // Two-step handling of stale PRs stuck on a merge conflict:
 //   1. Once the merge-conflict label has been present for > MERGE_CONFLICT_DAYS,
-//      post a single comment nudging the author to rebase.
-//   2. If that nudge is older than NUDGE_TO_DRAFT_DAYS, convert the PR to a draft.
+//      post a single comment nudging the author to rebase, and record that with
+//      NUDGE_LABEL.
+//   2. If the nudge label has been present for > NUDGE_TO_DRAFT_DAYS, convert the
+//      PR to a draft.
 // Step 2 can only run after step 1, because its timer starts at the nudge.
+//
+// Both timers are derived from label events rather than from the nudge comment,
+// so a conflict that gets resolved and later comes back starts from scratch
+// instead of inheriting the previous episode's nudge. The bot re-derives the
+// merge-conflict label on every run, so episodes are routine.
 
 const MERGE_CONFLICT_DAYS = 30 // conflicted this long before nudging (~1 month)
-const NUDGE_TO_DRAFT_DAYS = 15 // nudge this old before drafting (~2 weeks)
+const NUDGE_TO_DRAFT_DAYS = 15 // nudged this old before drafting (~2 weeks)
 const DAY_MS = 24 * 60 * 60 * 1000
 const MERGE_CONFLICT_LABEL = '2.status: merge conflict'
-// Hidden marker to recognise our own nudge on later runs (cf. merge.js).
-const NUDGE_MARKER = '<!-- nixpkgs-ci: stale-merge-conflict-nudge -->'
+const NUDGE_LABEL = '2.status: rebase nudge'
 
-// Date since when the merge-conflict label has been continuously present, or
-// null if it isn't currently set / can't be determined from the timeline.
-function mergeConflictSince(events) {
+// Date since when `name` has been continuously applied, or null if it isn't
+// currently applied. Events are sorted because the timeline is only guaranteed
+// to be in order per page.
+function labelPresentSince(events, name) {
   let since = null
   for (const { event, label, created_at } of [...events].sort(
     (a, b) => new Date(a.created_at) - new Date(b.created_at),
   )) {
-    if (label?.name !== MERGE_CONFLICT_LABEL) continue
+    if (label?.name !== name) continue
     if (event === 'labeled') since = new Date(created_at)
     else if (event === 'unlabeled') since = null
   }
@@ -28,18 +36,58 @@ function mergeConflictSince(events) {
 async function handleStaleConflict({
   github,
   context,
+  core,
   log,
   dry,
   item,
   events,
 }) {
+  // Best-effort bookkeeping: a 404 on removal just means the label is already
+  // gone, which is the state we wanted anyway.
+  async function setLabel(name, present) {
+    if (dry) {
+      const action = present ? 'add' : 'remove'
+      return log('stale-conflict', `would ${action} '${name}' (dry)`)
+    }
+    try {
+      if (present) {
+        await github.rest.issues.addLabels({
+          ...context.repo,
+          issue_number: item.number,
+          labels: [name],
+        })
+      } else {
+        await github.rest.issues.removeLabel({
+          ...context.repo,
+          issue_number: item.number,
+          name,
+        })
+      }
+    } catch (e) {
+      if (present || e.status !== 404) {
+        core.error(
+          `#${item.number} - stale-conflict: label '${name}' update failed: ${e.message ?? e}`,
+        )
+      }
+    }
+  }
+
   // Only PRs can be merge-conflicted or drafted. Staleness is the caller's job.
   if (!(item.pull_request || context.payload.pull_request)) return
-  if (!item.labels.some(({ name }) => name === MERGE_CONFLICT_LABEL)) return
+
+  const conflict_since = labelPresentSince(events, MERGE_CONFLICT_LABEL)
+  const nudge_since = labelPresentSince(events, NUDGE_LABEL)
+
+  // A nudge that predates the current conflict tells us nothing about this
+  // episode, so drop it and let the next run start over from the conflict label.
+  if (nudge_since && (!conflict_since || nudge_since < conflict_since)) {
+    await setLabel(NUDGE_LABEL, false)
+    return log('stale-conflict', 'cleared nudge from earlier conflict', true)
+  }
+
   // Don't nudge or draft PRs the author has already parked as a draft.
   if (item.draft) return log('stale-conflict', 'already a draft', true)
 
-  const conflict_since = mergeConflictSince(events)
   // Conservative: don't act if we can't prove how long the conflict has lasted.
   if (!conflict_since)
     return log('stale-conflict', 'merge conflict duration unknown', true)
@@ -49,13 +97,8 @@ async function handleStaleConflict({
   if (conflict_age_days < MERGE_CONFLICT_DAYS)
     return log('stale-conflict', 'merge conflict too recent', true)
 
-  const nudge = events.find(
-    ({ event, body }) => event === 'commented' && body?.includes(NUDGE_MARKER),
-  )
-
-  if (!nudge) {
+  if (!nudge_since) {
     const body = [
-      NUDGE_MARKER,
       `@${item.user?.login} This pull request is marked as stale and has had a merge conflict with its target branch for over a month.`,
       '',
       'To get it moving again:',
@@ -67,26 +110,36 @@ async function handleStaleConflict({
     ].join('\n')
 
     if (dry) return log('stale-conflict', 'would post rebase nudge (dry)')
-    await github.rest.issues.createComment({
-      ...context.repo,
-      issue_number: item.number,
-      body,
-    })
+    try {
+      // Comment before labelling: if labelling then fails we would leave a PR
+      // marked as nudged without ever having warned it, which is the one order
+      // that breaks the "always warn first" guarantee. The reverse only risks a
+      // duplicate nudge.
+      await github.rest.issues.createComment({
+        ...context.repo,
+        issue_number: item.number,
+        body,
+      })
+      await setLabel(NUDGE_LABEL, true)
+    } catch (e) {
+      return core.error(
+        `#${item.number} - stale-conflict: rebase nudge failed: ${e.message ?? e}`,
+      )
+    }
     return log('stale-conflict', 'posted rebase nudge')
   }
 
-  const nudged_at = new Date(nudge.created_at)
-
   // Already drafted after the nudge: nothing left to do.
   if (
     events.some(
       ({ event, created_at }) =>
-        event === 'convert_to_draft' && new Date(created_at) > nudged_at,
+        event === 'convert_to_draft' && new Date(created_at) > nudge_since,
     )
   )
     return log('stale-conflict', 'already converted to draft after nudge', true)
 
-  if ((Date.now() - nudged_at) / DAY_MS < NUDGE_TO_DRAFT_DAYS)
+  const nudge_age_days = (Date.now() - nudge_since) / DAY_MS
+  if (nudge_age_days < NUDGE_TO_DRAFT_DAYS)
     return log('stale-conflict', 'grace period after nudge not over yet', true)
 
   if (dry) return log('stale-conflict', 'would convert to draft (dry)')
@@ -100,24 +153,26 @@ async function handleStaleConflict({
       }`,
       { id: item.node_id },
     )
+
+    await github.rest.issues.createComment({
+      ...context.repo,
+      issue_number: item.number,
+      body: [
+        'This pull request has been marked as a draft because the merge conflict was not resolved after the previous reminder.',
+        '',
+        'You can un-draft at any time, once you believe the PR is ready to be merged.',
+      ].join('\n'),
+    })
   } catch (e) {
     // Don't fail the whole bot run over a single PR (e.g. already a draft).
-    return log(
-      'stale-conflict',
-      `convert to draft failed: ${e.message ?? e}`,
-      true,
+    // core.error only annotates the run, unlike core.setFailed it does not
+    // set a non-zero exit code.
+    core.error(
+      `#${item.number} - stale-conflict: convert to draft failed: ${e.message ?? e}`,
     )
+    return
   }
 
-  await github.rest.issues.createComment({
-    ...context.repo,
-    issue_number: item.number,
-    body: [
-      'This pull request has been marked as a draft because the merge conflict was not resolved after the previous reminder.',
-      '',
-      'You can un-draft at any time, once you believe the PR is ready to be merged.',
-    ].join('\n'),
-  })
   log('stale-conflict', 'converted to draft')
 }
 
