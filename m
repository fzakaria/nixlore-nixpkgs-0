From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mizani: 0.14.3 -> 0.14.4
Date: Wed, 28 Jan 2026 15:20:27 +0000
Message-ID: <484758.patch.1cb769711734@nixpkgs.nixlore.dev>
In-Reply-To: <484758@nixpkgs.nixlore.dev>
References: <484758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484758/commits/1cb7697117342017fa17eafd9211758ce65b06ed
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/has2k1/mizani/compare/v0.14.3...v0.14.4

Changelog: https://github.com/has2k1/mizani/releases/tag/v0.14.4
---
 pkgs/development/python-modules/mizani/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/mizani/default.nix b/pkgs/development/python-modules/mizani/default.nix
index 6035a4a37efd..d7f0c24b64b3 100644
--- a/pkgs/development/python-modules/mizani/default.nix
+++ b/pkgs/development/python-modules/mizani/default.nix
@@ -17,16 +17,16 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "mizani";
-  version = "0.14.3";
+  version = "0.14.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "has2k1";
     repo = "mizani";
-    tag = "v${version}";
-    hash = "sha256-LUustvdD+8J6xu4HrvdFlVHlPGnt+h/0ZvGH7ZiVBUY=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aBBT0zrBFi2LW1pU83sxeRJh0B2IXa/0UNyXMfWSyAI=";
   };
 
   build-system = [ setuptools-scm ];
@@ -48,8 +48,8 @@ buildPythonPackage rec {
   meta = {
     description = "Scales for Python";
     homepage = "https://github.com/has2k1/mizani";
-    changelog = "https://github.com/has2k1/mizani/releases/tag/v${version}";
+    changelog = "https://github.com/has2k1/mizani/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ samuela ];
   };
-}
+})
