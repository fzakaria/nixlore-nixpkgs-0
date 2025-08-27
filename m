From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/eval/compare: avoid CI failures on non-github maintainer records
Date: Wed, 27 Aug 2025 05:59:37 +0000
Message-ID: <437407.patch.43d5f641ee03@nixpkgs.nixlore.dev>
In-Reply-To: <437407@nixpkgs.nixlore.dev>
References: <437407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437407/commits/43d5f641ee03025c3790e06d022304c8ea623bb2
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/eval/compare/maintainers.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/ci/eval/compare/maintainers.nix b/ci/eval/compare/maintainers.nix
index 43ae050acba4..c33e9d03aca0 100644
--- a/ci/eval/compare/maintainers.nix
+++ b/ci/eval/compare/maintainers.nix
@@ -95,14 +95,20 @@ let
 
   attrsWithModifiedFiles = builtins.filter (pkg: anyMatchingFiles pkg.filenames) attrsWithFilenames;
 
+  # TODO: create ping lists for other contacts once non-GitHub ping
+  #  implementations get merged
   listToPing = lib.concatMap (
     pkg:
-    builtins.map (maintainer: {
-      id = maintainer.githubId;
-      inherit (maintainer) github;
-      packageName = pkg.name;
-      dueToFiles = pkg.filenames;
-    }) pkg.maintainers
+    builtins.map
+      (maintainer: {
+        id = maintainer.githubId;
+        inherit (maintainer) github;
+        packageName = pkg.name;
+        dueToFiles = pkg.filenames;
+      })
+      # TODO: If community consensus (e.g. an RFC) makes `githubId` mandatory,
+      #  simplify to `pkg.maintainers`
+      (builtins.filter (maintainer: maintainer ? githubId) pkg.maintainers)
   ) attrsWithModifiedFiles;
 
   byMaintainer = lib.groupBy (ping: toString ping.${if byName then "github" else "id"}) listToPing;
