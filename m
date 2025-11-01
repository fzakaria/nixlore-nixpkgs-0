From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] ci/github-script/merge: improve maintainer check
Date: Sat, 01 Nov 2025 22:21:13 +0000
Message-ID: <457652.patch.2d0a8791fea8@nixpkgs.nixlore.dev>
In-Reply-To: <457652@nixpkgs.nixlore.dev>
References: <457652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457652/commits/2d0a8791fea8a1b16161d3d0e41f6fad10986da8
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/github-script/merge.js | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
index 255446c457b2..8abc6a2ec2bd 100644
--- a/ci/github-script/merge.js
+++ b/ci/github-script/merge.js
@@ -7,6 +7,10 @@ function runChecklist({
   user,
   userIsMaintainer,
 }) {
+  const allByName = files.every(({ filename }) =>
+    filename.startsWith('pkgs/by-name/'),
+  )
+
   const packages = files
     .filter(({ filename }) => filename.startsWith('pkgs/by-name/'))
     .map(({ filename }) => filename.split('/')[3])
@@ -23,9 +27,7 @@ function runChecklist({
       'staging',
       'staging-next',
     ].includes(pull_request.base.ref),
-    'PR touches only files in `pkgs/by-name/`.': files.every(({ filename }) =>
-      filename.startsWith('pkgs/by-name/'),
-    ),
+    'PR touches only files in `pkgs/by-name/`.': allByName,
     'PR authored by r-ryantm or committer.':
       pull_request.user.login === 'r-ryantm' ||
       committers.has(pull_request.user.id),
@@ -33,9 +35,12 @@ function runChecklist({
 
   if (user) {
     checklist[`${user.login} can use the merge bot.`] = userIsMaintainer
-    checklist[
-      `${user.login} is eligible to merge changes to the touched packages.`
-    ] = eligible.has(user.id)
+    if (allByName) {
+      // We can only determine the below, if all packages are in by-name, since
+      // we can't reliably relate changed files to packages outside by-name.
+      checklist[`${user.login} is a maintainer of all touched packages.`] =
+        eligible.has(user.id)
+    }
   } else {
     // This is only used when no user is passed, i.e. for labeling.
     checklist['PR has maintainers eligible to merge.'] = eligible.size > 0
