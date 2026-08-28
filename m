From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.fontbakery: switch to fetchFromGitHub
Date: Fri, 28 Aug 2026 09:48:52 +0000
Message-ID: <557334.patch.6941c5e3a1d0@nixpkgs.nixlore.dev>
In-Reply-To: <557334@nixpkgs.nixlore.dev>
References: <557334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557334/commits/6941c5e3a1d0463b97e53327e37144c042e0254f
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also switch to finalAttrs
---
 .../python-modules/fontbakery/default.nix        | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/fontbakery/default.nix b/pkgs/development/python-modules/fontbakery/default.nix
index 253af52acd22..c9998b9d09ca 100644
--- a/pkgs/development/python-modules/fontbakery/default.nix
+++ b/pkgs/development/python-modules/fontbakery/default.nix
@@ -10,8 +10,8 @@
   collidoscope,
   defcon,
   dehinter,
-  fetchPypi,
   font-v,
+  fetchFromGitHub,
   fonttools,
   freetype-py,
   gflanguages,
@@ -45,14 +45,16 @@
   vharfbuzz,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "fontbakery";
   version = "1.1.0";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-cLQNjrpk8m3Rm1VBC4FNGB7e/E+hjIqcStFSDqfVIk4=";
+  src = fetchFromGitHub {
+    owner = "fonttools";
+    repo = "fontbakery";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-IkGcaRW8RjwR/foACR38HtCuETyXTyCjpIUaY+awMQo=";
   };
 
   env.PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION = "python";
@@ -164,9 +166,9 @@ buildPythonPackage rec {
   meta = {
     description = "Tool for checking the quality of font projects";
     homepage = "https://github.com/googlefonts/fontbakery";
-    changelog = "https://github.com/fonttools/fontbakery/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/fonttools/fontbakery/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
     mainProgram = "fontbakery";
     maintainers = with lib.maintainers; [ danc86 ];
   };
-}
+})
