From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lctime: 0.0.27 -> 0.0.28; use finalAttrs & add changelog
Date: Tue, 20 Jan 2026 14:02:15 +0000
Message-ID: <481954.patch.ff649fab6dd8@nixpkgs.nixlore.dev>
In-Reply-To: <481954@nixpkgs.nixlore.dev>
References: <481954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481954/commits/ff649fab6dd889ba60a20c3e21b1a2120a38e7d5
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lc/lctime/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/lc/lctime/package.nix b/pkgs/by-name/lc/lctime/package.nix
index ceaa45443ccd..daed70c1792e 100644
--- a/pkgs/by-name/lc/lctime/package.nix
+++ b/pkgs/by-name/lc/lctime/package.nix
@@ -9,17 +9,17 @@
   writableTmpDirAsHomeHook,
 }:
 
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "lctime";
-  version = "0.0.27";
+  version = "0.0.28";
   pyproject = true;
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "librecell";
     repo = "lctime";
-    tag = version;
-    hash = "sha256-KKZhsKNTr+J5+rLUdlwGMsUCa6NYY1X9yaujPe1c0Do=";
+    tag = finalAttrs.version;
+    hash = "sha256-Td56NtqcI8763hw/XVxLP7+qExraapN9ULD3ZolfR6M=";
   };
 
   build-system = with python3Packages; [
@@ -32,7 +32,6 @@ python3Packages.buildPythonApplication rec {
     liberty-parser
     networkx
     numpy
-    pyspice
     scipy
     sympy
   ];
@@ -77,7 +76,7 @@ python3Packages.buildPythonApplication rec {
         ''
           cd "$HOME"
 
-          cp -R "${src}/tests/"* .
+          cp -R "${finalAttrs.src}/tests/"* .
           patchShebangs *.sh
 
           mkdir -p $out
@@ -94,8 +93,9 @@ python3Packages.buildPythonApplication rec {
       cc-by-sa-40
       cc0
     ];
+    changelog = "https://codeberg.org/librecell/lctime/releases/tag/${finalAttrs.src.tag}";
     maintainers = with lib.maintainers; [ eljamm ];
     teams = with lib.teams; [ ngi ];
     mainProgram = "lctime";
   };
-}
+})
