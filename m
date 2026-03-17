From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pybind11: use finalAttrs
Date: Tue, 17 Mar 2026 05:07:07 +0000
Message-ID: <500636.patch.bf9ed600bb5a@nixpkgs.nixlore.dev>
In-Reply-To: <500636@nixpkgs.nixlore.dev>
References: <500636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500636/commits/bf9ed600bb5abd63642fd1878464bbafc672f1fb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pybind11/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pybind11/default.nix b/pkgs/development/python-modules/pybind11/default.nix
index a4aec5b80ec7..b4ad44050799 100644
--- a/pkgs/development/python-modules/pybind11/default.nix
+++ b/pkgs/development/python-modules/pybind11/default.nix
@@ -6,7 +6,6 @@
   cmake,
   ninja,
   scikit-build-core,
-  pybind11,
   boost,
   eigen,
   python,
@@ -29,7 +28,7 @@ let
     };
   } ./setup-hook.sh;
 in
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pybind11";
   version = "3.0.2";
   pyproject = true;
@@ -37,14 +36,14 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "pybind";
     repo = "pybind11";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-T09+cS8J3wG1NisgwBUh6g5KreOp9d5U1qOKS6x1pKk=";
   };
 
   build-system = [
     cmake
     ninja
-    pybind11.passthru.scikit-build-core-no-tests
+    finalAttrs.passthru.scikit-build-core-no-tests
   ];
 
   buildInputs = lib.optionals buildTests [
@@ -105,7 +104,7 @@ buildPythonPackage rec {
 
   meta = {
     homepage = "https://github.com/pybind/pybind11";
-    changelog = "https://github.com/pybind/pybind11/blob/${src.tag}/docs/changelog.md";
+    changelog = "https://github.com/pybind/pybind11/blob/${finalAttrs.src.tag}/docs/changelog.md";
     description = "Seamless operability between C++11 and Python";
     mainProgram = "pybind11-config";
     longDescription = ''
@@ -119,4 +118,4 @@ buildPythonPackage rec {
       dotlambda
     ];
   };
-}
+})
