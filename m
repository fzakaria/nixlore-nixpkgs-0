From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ci/eval/compare/maintainers: ignore files in pkgs/top-level
Date: Tue, 01 Sep 2026 11:29:29 +0000
Message-ID: <558763.patch.2841b106808f@nixpkgs.nixlore.dev>
In-Reply-To: <558763@nixpkgs.nixlore.dev>
References: <558763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558763/commits/2841b106808f3baaf97d2b9bf11444cd6b0d18d8
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the most common cases of #516896.
---
 ci/eval/compare/maintainers.nix | 46 ++++++++++++++++++---------------
 1 file changed, 25 insertions(+), 21 deletions(-)

diff --git a/ci/eval/compare/maintainers.nix b/ci/eval/compare/maintainers.nix
index a471aa769ff2..da30afe69fe0 100644
--- a/ci/eval/compare/maintainers.nix
+++ b/ci/eval/compare/maintainers.nix
@@ -50,29 +50,33 @@ let
 
   anyMatchingFiles = files: lib.any anyMatchingFile files;
 
+  isIgnoredFile = file: lib.hasPrefix "pkgs/top-level/" file;
+
   relevantFilenames =
     drv:
-    (lib.unique (
-      map (pos: lib.removePrefix nixpkgsRoot pos.file) (
-        lib.filter (x: x != null) [
-          (drv.meta.maintainersPosition or null)
-          (drv.meta.teamsPosition or null)
-          (lib.unsafeGetAttrPos "src" drv)
-          (lib.unsafeGetAttrPos "pname" drv)
-          (lib.unsafeGetAttrPos "version" drv)
-        ]
-        ++ lib.optionals (drv ? meta.position) [
-          # Use ".meta.position" for cases when most of the package is
-          # defined in a "common" section and the only place where
-          # reference to the file with a derivation the "pos"
-          # attribute.
-          #
-          # ".meta.position" has the following form:
-          #   "pkgs/tools/package-management/nix/default.nix:155"
-          # We transform it to the following:
-          #   { file = "pkgs/tools/package-management/nix/default.nix"; }
-          { file = lib.head (lib.splitString ":" drv.meta.position); }
-        ]
+    (lib.filter (file: !(isIgnoredFile file)) (
+      lib.unique (
+        map (pos: lib.removePrefix nixpkgsRoot pos.file) (
+          lib.filter (x: x != null) [
+            (drv.meta.maintainersPosition or null)
+            (drv.meta.teamsPosition or null)
+            (lib.unsafeGetAttrPos "src" drv)
+            (lib.unsafeGetAttrPos "pname" drv)
+            (lib.unsafeGetAttrPos "version" drv)
+          ]
+          ++ lib.optionals (drv ? meta.position) [
+            # Use ".meta.position" for cases when most of the package is
+            # defined in a "common" section and the only place where
+            # reference to the file with a derivation the "pos"
+            # attribute.
+            #
+            # ".meta.position" has the following form:
+            #   "pkgs/tools/package-management/nix/default.nix:155"
+            # We transform it to the following:
+            #   { file = "pkgs/tools/package-management/nix/default.nix"; }
+            { file = lib.head (lib.splitString ":" drv.meta.position); }
+          ]
+        )
       )
     ));
 
