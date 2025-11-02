From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] ci/github-script/merge: support OR conditions
Date: Sun, 02 Nov 2025 15:46:13 +0000
Message-ID: <457832.patch.c94fecbc7fbf@nixpkgs.nixlore.dev>
In-Reply-To: <457832@nixpkgs.nixlore.dev>
References: <457832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457832/commits/c94fecbc7fbfb053d70681abf2ab535056d437bb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This supports AND on the first and OR on the second level, which is
needed for some follow up work like backports, approval based merges or
trusted maintainers.

(cherry picked from commit 84d6678f3bfd87436e25995abef9412ef5071e12)
---
 ci/README.md              |  4 +++-
 ci/github-script/merge.js | 23 +++++++++++++++++------
 2 files changed, 20 insertions(+), 7 deletions(-)

diff --git a/ci/README.md b/ci/README.md
index 4d8c57a70d28..500abbfb637f 100644
--- a/ci/README.md
+++ b/ci/README.md
@@ -44,7 +44,9 @@ To ensure security and a focused utility, the bot adheres to specific limitation
 
 - The PR targets `master`, `staging`, or `staging-next`.
 - The PR only touches packages located under `pkgs/by-name/*`.
-- The PR is authored by [@r-ryantm](https://nix-community.github.io/nixpkgs-update/r-ryantm/) or a [committer][@NixOS/nixpkgs-committers].
+- The PR is either:
+  - authored by a [committer][@NixOS/nixpkgs-committers], or
+  - created by [@r-ryantm](https://nix-community.github.io/nixpkgs-update/r-ryantm/).
 - The user attempting to merge is a member of [@NixOS/nixpkgs-maintainers].
 - The user attempting to merge is a maintainer of all packages touched by the PR.
 
diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
index 40ab02ae09d9..5128124ac2eb 100644
--- a/ci/github-script/merge.js
+++ b/ci/github-script/merge.js
@@ -28,9 +28,10 @@ function runChecklist({
       'staging-next',
     ].includes(pull_request.base.ref),
     'PR touches only packages in `pkgs/by-name/`.': allByName,
-    'PR authored by r-ryantm or committer.':
-      pull_request.user.login === 'r-ryantm' ||
-      committers.has(pull_request.user.id),
+    'PR is at least one of:': {
+      'Authored by a committer.': committers.has(pull_request.user.id),
+      'Created by r-ryantm.': pull_request.user.login === 'r-ryantm',
+    },
   }
 
   if (user) {
@@ -48,7 +49,9 @@ function runChecklist({
     checklist['PR has maintainers eligible to merge.'] = eligible.size > 0
   }
 
-  const result = Object.values(checklist).every(Boolean)
+  const result = Object.values(checklist).every((v) =>
+    typeof v === 'boolean' ? v : Object.values(v).some(Boolean),
+  )
 
   log('checklist', JSON.stringify(checklist))
   log('eligible', JSON.stringify(Array.from(eligible)))
@@ -255,8 +258,16 @@ async function handleMerge({
       `@${comment.user.login} wants to merge this PR.`,
       '',
       'Requirements to merge this PR with `@NixOS/nixpkgs-merge-bot merge`:',
-      ...Object.entries(checklist).map(
-        ([msg, res]) => `- :${res ? 'white_check_mark' : 'x'}: ${msg}`,
+      ...Object.entries(checklist).flatMap(([msg, res]) =>
+        typeof res === 'boolean'
+          ? `- :${res ? 'white_check_mark' : 'x'}: ${msg}`
+          : [
+              `- :${Object.values(res).some(Boolean) ? 'white_check_mark' : 'x'}: ${msg}`,
+              ...Object.entries(res).map(
+                ([msg, res]) =>
+                  `  - ${res ? ':white_check_mark:' : ':white_large_square:'} ${msg}`,
+              ),
+            ],
       ),
       '',
     ]
