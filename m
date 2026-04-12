From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.textual-image: modernize
Date: Sun, 12 Apr 2026 16:50:43 +0000
Message-ID: <509309.patch.0cc192e5c28b@nixpkgs.nixlore.dev>
In-Reply-To: <509309@nixpkgs.nixlore.dev>
References: <509309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509309/commits/0cc192e5c28b032ddc21c2572bf1d757a5787ce8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- remove comments
---
 .../python-modules/textual-image/default.nix      | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/textual-image/default.nix b/pkgs/development/python-modules/textual-image/default.nix
index c8adb256106d..01b11583d3e6 100644
--- a/pkgs/development/python-modules/textual-image/default.nix
+++ b/pkgs/development/python-modules/textual-image/default.nix
@@ -2,19 +2,14 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-
-  # dependencies
   rich,
-
-  # tests
   pillow,
   pytestCheckHook,
   syrupy,
-
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "textual-image";
   version = "0.11.0";
   pyproject = true;
@@ -22,11 +17,11 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "lnqs";
     repo = "textual-image";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-nWP4pxFcsjDA/SIrKXHjufiQaxHGgPpC1ZIti+TW+f0=";
   };
 
-  buildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
   dependencies = [
     pillow
@@ -45,8 +40,8 @@ buildPythonPackage rec {
   meta = {
     description = "Render images in the terminal with Textual and rich";
     homepage = "https://github.com/lnqs/textual-image/";
-    changelog = "https://github.com/lnqs/textual-image/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/lnqs/textual-image/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.lgpl3;
     maintainers = with lib.maintainers; [ gaelj ];
   };
-}
+})
