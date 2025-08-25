From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.einops: modernize with tmpdir hook, build-system
Date: Mon, 25 Aug 2025 16:24:39 +0000
Message-ID: <436813.patch.8e22159cad7c@nixpkgs.nixlore.dev>
In-Reply-To: <436813@nixpkgs.nixlore.dev>
References: <436813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436813/commits/8e22159cad7c695176e41a27fcd7e6ad65abb2d8
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/einops/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/einops/default.nix b/pkgs/development/python-modules/einops/default.nix
index 5c967063d45e..24757c9268b4 100644
--- a/pkgs/development/python-modules/einops/default.nix
+++ b/pkgs/development/python-modules/einops/default.nix
@@ -9,6 +9,7 @@
   parameterized,
   pillow,
   pytestCheckHook,
+  writableTmpDirAsHomeHook,
   pythonOlder,
   torch,
 }:
@@ -27,9 +28,10 @@ buildPythonPackage rec {
     hash = "sha256-J9m5LMOleHf2UziUbOtwf+DFpu/wBDcAyHUor4kqrR8=";
   };
 
-  nativeBuildInputs = [ hatchling ];
+  build-system = [ hatchling ];
 
   nativeCheckInputs = [
+    writableTmpDirAsHomeHook
     jupyter
     nbconvert
     numpy
@@ -41,10 +43,6 @@ buildPythonPackage rec {
 
   env.EINOPS_TEST_BACKENDS = "numpy";
 
-  preCheck = ''
-    export HOME=$(mktemp -d);
-  '';
-
   pythonImportsCheck = [ "einops" ];
 
   disabledTests = [
