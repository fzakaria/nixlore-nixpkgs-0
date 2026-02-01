From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] ci/github-script/bot: fix type errors
Date: Sun, 01 Feb 2026 05:29:42 +0000
Message-ID: <485846.patch.49797bfb740c@nixpkgs.nixlore.dev>
In-Reply-To: <485846@nixpkgs.nixlore.dev>
References: <485846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485846/commits/49797bfb740cb538cad5ca95e3d73bf2e98892df
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add missing workflowRunId parameter to all downloadArtifact calls.
The @actions/artifact API requires this field in the findBy object.

Also fix Date arithmetic by calling .getTime() - TypeScript correctly
flags that Date objects can't be subtracted from numbers without
explicit conversion.

Found by TypeScript.
---
 ci/github-script/bot.js | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
index b360d54347f0..56f1ad4a7f09 100644
--- a/ci/github-script/bot.js
+++ b/ci/github-script/bot.js
@@ -59,6 +59,7 @@ module.exports = async ({ github, context, core, dry }) => {
 
       await artifactClient.downloadArtifact(artifact.id, {
         findBy: {
+          workflowRunId: run.id,
           repositoryName: context.repo.repo,
           repositoryOwner: context.repo.owner,
           token: core.getInput('github-token'),
@@ -278,7 +279,7 @@ module.exports = async ({ github, context, core, dry }) => {
     // This is intentionally less than the time that Eval takes, so that the label job
     // running after Eval can indeed label the PR as conflicted if that is the case.
     const merge_commit_sha_valid =
-      Date.now() - new Date(pull_request.created_at) > 3 * 60 * 1000
+      Date.now() - new Date(pull_request.created_at).getTime() > 3 * 60 * 1000
 
     const prLabels = {
       // We intentionally don't use the mergeable or mergeable_state attributes.
@@ -373,6 +374,7 @@ module.exports = async ({ github, context, core, dry }) => {
 
       await artifactClient.downloadArtifact(artifact.id, {
         findBy: {
+          workflowRunId: run_id,
           repositoryName: context.repo.repo,
           repositoryOwner: context.repo.owner,
           token: core.getInput('github-token'),
@@ -740,6 +742,7 @@ module.exports = async ({ github, context, core, dry }) => {
             artifact.id,
             {
               findBy: {
+                workflowRunId: lastRun.id,
                 repositoryName: context.repo.repo,
                 repositoryOwner: context.repo.owner,
                 token: core.getInput('github-token'),
