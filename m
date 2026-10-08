From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.imagededup: modernize
Date: Thu, 08 Oct 2026 21:36:38 +0000
Message-ID: <571886.patch.fa25501d269d@nixpkgs.nixlore.dev>
In-Reply-To: <571886@nixpkgs.nixlore.dev>
References: <571886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571886/commits/fa25501d269d34e0b42b8e8ff3c78d7d20014e51
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/imagededup/default.nix        | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/imagededup/default.nix b/pkgs/development/python-modules/imagededup/default.nix
index 4ec51494bc37..45f341788b42 100644
--- a/pkgs/development/python-modules/imagededup/default.nix
+++ b/pkgs/development/python-modules/imagededup/default.nix
@@ -14,6 +14,7 @@
   torch,
   torchvision,
   tqdm,
+  writableTmpDirAsHomeHook,
 }:
 let
   MobileNetV3 = fetchurl {
@@ -29,7 +30,7 @@ let
     hash = "sha256-I6uLzVvb72GnpDuRrcrYH2Iv1/NvtJNaVpgo13iIxE4=";
   };
 in
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "imagededup";
   version = "0.3.3.post2";
   pyproject = true;
@@ -37,7 +38,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "idealo";
     repo = "imagededup";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-+/83xsfbrny8x7szVQezix+FBYvoeYXNfTA+Go18ASY=";
   };
 
@@ -47,12 +48,12 @@ buildPythonPackage rec {
       --replace-fail 'exclude = ["tests*"]' 'exclude = ["tests*", "mkdocs*"]'
   '';
 
-  nativeBuildInputs = [
+  build-system = [
     cython
     setuptools
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     matplotlib
     pillow
     pywavelets
@@ -65,11 +66,10 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytest-mock
     pytestCheckHook
+    writableTmpDirAsHomeHook
   ];
 
   preCheck = ''
-    export HOME=$(mktemp -d)
-
     # Checks with CNN are preloaded to avoid downloads in the check phase
     mkdir -p $HOME/.cache/torch/hub/checkpoints/
     ln -s ${MobileNetV3} $HOME/.cache/torch/hub/checkpoints/${MobileNetV3.name}
@@ -86,9 +86,9 @@ buildPythonPackage rec {
 
   meta = {
     homepage = "https://idealo.github.io/imagededup/";
-    changelog = "https://github.com/idealo/imagededup/releases/tag/${src.tag}";
+    changelog = "https://github.com/idealo/imagededup/releases/tag/${finalAttrs.src.tag}";
     description = "Finding duplicate images made easy";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ stunkymonkey ];
   };
-}
+})
