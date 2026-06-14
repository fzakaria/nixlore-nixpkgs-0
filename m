From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.ydiff: modernize
Date: Sun, 14 Jun 2026 12:42:23 +0000
Message-ID: <531648.patch.05b52ad9c5b8@nixpkgs.nixlore.dev>
In-Reply-To: <531648@nixpkgs.nixlore.dev>
References: <531648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531648/commits/05b52ad9c5b846ea5a8af56a6adff8f276585df8
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ydiff/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ydiff/default.nix b/pkgs/development/python-modules/ydiff/default.nix
index d63ec24f910f..d778a8a9804d 100644
--- a/pkgs/development/python-modules/ydiff/default.nix
+++ b/pkgs/development/python-modules/ydiff/default.nix
@@ -11,15 +11,17 @@
   less,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "ydiff";
   version = "1.5";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "ymattw";
     repo = "ydiff";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-9a7M6+CqGRvO1yainImN2RQVH3XMxE9PTLXJGKekXLg=";
   };
 
@@ -47,6 +49,8 @@ buildPythonPackage rec {
     runHook postCheck
   '';
 
+  pythonImportsCheck = [ "ydiff" ];
+
   meta = {
     description = "View colored, incremental diff in workspace or from stdin with side by side and auto pager support (Was \"cdiff\")";
     mainProgram = "ydiff";
@@ -63,4 +67,4 @@ buildPythonPackage rec {
       despsyched
     ];
   };
-}
+})
