From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/scripts/update.nix: add skip-teams argument
Date: Sun, 08 Nov 2026 02:49:00 +0000
Message-ID: <584806.patch.a648b3e1bab7@nixpkgs.nixlore.dev>
In-Reply-To: <584806@nixpkgs.nixlore.dev>
References: <584806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584806/commits/a648b3e1bab73631ef7eba4048d2e6da498b9cbe
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, GPT-6.1-Sol medium
---
 maintainers/scripts/update.nix | 28 ++++++++++++++++------------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/maintainers/scripts/update.nix b/maintainers/scripts/update.nix
index 9093c6e945c4..84dc9eaff6ef 100644
--- a/maintainers/scripts/update.nix
+++ b/maintainers/scripts/update.nix
@@ -8,6 +8,7 @@
 {
   package ? null,
   maintainer ? null,
+  skip-teams ? false,
   team ? null,
   predicate ? null,
   get-script ? pkg: pkg.updateScript or null,
@@ -146,20 +147,18 @@ let
           throw "Maintainer with name `${maintainer'} does not exist in `maintainers/maintainer-list.nix`."
         else
           builtins.getAttr maintainer' lib.maintainers;
+
+      maintainerAttribute = if isTrue skip-teams then "nonTeamMaintainers" else "maintainers";
     in
     packagesWithUpdateScriptMatchingPredicate (
       path: pkg:
-      (
-        if builtins.hasAttr "maintainers" pkg.meta then
-          (
-            if builtins.isList pkg.meta.maintainers then
-              builtins.elem maintainer pkg.meta.maintainers
-            else
-              maintainer == pkg.meta.maintainers
-          )
-        else
-          false
-      )
+      let
+        maintainers = pkg.meta.${maintainerAttribute} or [ ];
+      in
+      if builtins.isList maintainers then
+        builtins.elem maintainer maintainers
+      else
+        maintainer == maintainers
     );
 
   # Recursively find all packages under `path` in `pkgs` with updateScript.
@@ -211,7 +210,12 @@ let
         % nix-shell maintainers/scripts/update.nix --argstr maintainer garbas
 
     to run all update scripts for all packages that lists \`garbas\` as a maintainer
-    and have \`updateScript\` defined, or:
+    and have \`updateScript\` defined. This includes packages maintained through team
+    membership. To select only packages that explicitly list the maintainer, add:
+
+        --arg skip-teams true
+
+    Or select packages maintained by a team:
 
         % nix-shell maintainers/scripts/update.nix --argstr team ngi
 
