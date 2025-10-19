From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script/labels: prevent closing purposely-empty PRs
Date: Sun, 19 Oct 2025 09:42:18 +0000
Message-ID: <453484.patch.7b9f3af61346@nixpkgs.nixlore.dev>
In-Reply-To: <453484@nixpkgs.nixlore.dev>
References: <453484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453484/commits/7b9f3af61346f7a8e7ad2a2d61cef9b68c421b0c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some PRs are empty on purpose, for example the yearly notification about
the election for voters. We should not close these because the merge
commit is empty - only if there was a change intended, but the merge
commit *becomes* empty, we should act.

(cherry picked from commit a705a34a22e7b528c47f0b1486066c8398680e95)
---
 ci/github-script/labels.js | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/ci/github-script/labels.js b/ci/github-script/labels.js
index c57a9bb60a56..2d7bafb6c5ae 100644
--- a/ci/github-script/labels.js
+++ b/ci/github-script/labels.js
@@ -26,7 +26,10 @@ module.exports = async ({ github, context, core, dry }) => {
     // be detected, no maintainers pinged.
     // We can just check the temporary merge commit, and if it's empty the PR can safely be
     // closed - there are no further changes.
-    if (pull_request.merge_commit_sha) {
+    // We only do this for PRs, which are non-empty to start with. This avoids closing PRs
+    // which have been created with an empty commit for notification purposes, for example
+    // the yearly election notification for voters.
+    if (pull_request.merge_commit_sha && pull_request.changed_files > 0) {
       const commit = (
         await github.rest.repos.getCommit({
           ...context.repo,
