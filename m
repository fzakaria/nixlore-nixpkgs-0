From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] python3Packages.tensorboardx: 2.6.2.2 -> 2.6.4
Date: Sat, 14 Feb 2026 19:06:10 +0000
Message-ID: <490474.patch.8432c31e8955@nixpkgs.nixlore.dev>
In-Reply-To: <490474@nixpkgs.nixlore.dev>
References: <490474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490474/commits/8432c31e8955457a48552c9465fd6dfb48ea63e2
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/lanpa/tensorboardX/blob/v2.6.4/HISTORY.rst

This commit was automatically generated using update-python-libraries.
---
 .../python-modules/tensorboardx/default.nix   | 26 ++++++++++++-------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/tensorboardx/default.nix b/pkgs/development/python-modules/tensorboardx/default.nix
index 52f5886b1ac7..f0658b4aad10 100644
--- a/pkgs/development/python-modules/tensorboardx/default.nix
+++ b/pkgs/development/python-modules/tensorboardx/default.nix
@@ -1,15 +1,16 @@
 {
   boto3,
   buildPythonPackage,
-  crc32c,
   fetchFromGitHub,
   lib,
   matplotlib,
   moto,
   numpy,
+  packaging,
   protobuf,
   pytestCheckHook,
   torch,
+  setuptools,
   setuptools-scm,
   soundfile,
   stdenv,
@@ -19,26 +20,33 @@
 
 buildPythonPackage rec {
   pname = "tensorboardx";
-  version = "2.6.2.2";
-  format = "setuptools";
+  version = "2.6.4";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lanpa";
     repo = "tensorboardX";
     tag = "v${version}";
-    hash = "sha256-4eMkjya0B+r/DMQobeFJCfYHwnTOWrb+aNkkW2XvoqY=";
+    hash = "sha256-GZQUJCiCKVthO95jHMIzNFcBM3R85BkyxO74CKCzizc=";
   };
 
-  nativeBuildInputs = [
-    protobuf
+  postPatch = ''
+    # https://github.com/lanpa/tensorboardX/pull/761
+    substituteInPlace tensorboardX/utils.py tests/test_utils.py \
+      --replace-fail "newshape=" "shape="
+  '';
+
+  build-system = [
+    setuptools
     setuptools-scm
   ];
 
   # required to make tests deterministic
   env.PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION = "python";
 
-  propagatedBuildInputs = [
-    crc32c
+  dependencies = [
+    packaging
+    protobuf
     numpy
   ];
 
@@ -79,7 +87,7 @@ buildPythonPackage rec {
     description = "Library for writing tensorboard-compatible logs";
     homepage = "https://tensorboardx.readthedocs.io";
     downloadPage = "https://github.com/lanpa/tensorboardX";
-    changelog = "https://github.com/lanpa/tensorboardX/blob/${src.rev}/HISTORY.rst";
+    changelog = "https://github.com/lanpa/tensorboardX/blob/${src.tag}/HISTORY.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       lebastr
