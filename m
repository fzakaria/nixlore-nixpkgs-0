From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xpra: modernize slightly
Date: Tue, 14 Jul 2026 02:27:31 +0000
Message-ID: <541665.patch.bdb0212b2bd2@nixpkgs.nixlore.dev>
In-Reply-To: <541665@nixpkgs.nixlore.dev>
References: <541665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541665/commits/bdb0212b2bd21cce792940374a6747179b9f5c8f
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/xp/xpra/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xp/xpra/package.nix b/pkgs/by-name/xp/xpra/package.nix
index 10e06efdb17b..81f65e18290c 100644
--- a/pkgs/by-name/xp/xpra/package.nix
+++ b/pkgs/by-name/xp/xpra/package.nix
@@ -59,6 +59,7 @@
   withHtml ? true,
   xpra-html5,
   udevCheckHook,
+  versionCheckHook,
 }:
 
 let
@@ -104,7 +105,9 @@ in
 effectiveBuildPythonApplication rec {
   pname = "xpra";
   version = "6.4.4";
-  format = "setuptools";
+  pyproject = true;
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Xpra-org";
@@ -133,6 +136,7 @@ effectiveBuildPythonApplication rec {
   };
 
   nativeBuildInputs = [
+    python3.pkgs.setuptools
     clang
     cython
     gobject-introspection
@@ -283,10 +287,10 @@ effectiveBuildPythonApplication rec {
     ln -s ${xpra-html5}/share/xpra/www $out/share/xpra/www;
   '';
 
-  # doCheck = false;
-
   enableParallelBuilding = true;
 
+  nativeCheckInputs = [ versionCheckHook ];
+
   passthru = {
     inherit xf86videodummy;
     updateScript = ./update.sh;
