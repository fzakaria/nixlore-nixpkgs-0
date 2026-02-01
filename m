From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcovr: 8.4 -> 8.6
Date: Sun, 01 Feb 2026 01:49:06 +0000
Message-ID: <485804.patch.bd890bea27cd@nixpkgs.nixlore.dev>
In-Reply-To: <485804@nixpkgs.nixlore.dev>
References: <485804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485804/commits/bd890bea27cdff961917c92bb93ad43d0df4a255
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gc/gcovr/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gc/gcovr/package.nix b/pkgs/by-name/gc/gcovr/package.nix
index e2e0948687fa..c1e55186f561 100644
--- a/pkgs/by-name/gc/gcovr/package.nix
+++ b/pkgs/by-name/gc/gcovr/package.nix
@@ -5,18 +5,19 @@
   fetchFromGitHub,
   writableTmpDirAsHomeHook,
   gitMinimal,
+  libgcc,
 }:
 
 python3Packages.buildPythonPackage (finalAttrs: {
   pname = "gcovr";
-  version = "8.4";
+  version = "8.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gcovr";
     repo = "gcovr";
     tag = finalAttrs.version;
-    hash = "sha256-v3jNODYD9qa3mwttfuldhhIHrfR5LcsZ+WNWiOWb35E=";
+    hash = "sha256-DugV3Pcu6VKT/ID1iWFuajQpo+D3h8zpZmKe9Or8BGw=";
   };
 
   build-system = with python3Packages; [
@@ -28,11 +29,11 @@ python3Packages.buildPythonPackage (finalAttrs: {
   # pythonRelaxDeps do not work on pyproject.toml
   preBuild = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "hatchling==1.26.3" "hatchling"
+      --replace-fail "hatchling==1.27.0" "hatchling"
     substituteInPlace pyproject.toml \
-      --replace-fail "hatch-fancy-pypi-readme==24.1.0" "hatch-fancy-pypi-readme>=24.1.0"
+      --replace-fail "hatch-fancy-pypi-readme==25.1.0" "hatch-fancy-pypi-readme"
     substituteInPlace pyproject.toml \
-      --replace-fail "hatch-vcs==0.4.0" "hatch-vcs>=0.4.0"
+      --replace-fail "hatch-vcs==0.5.0" "hatch-vcs"
   '';
 
   dependencies =
@@ -56,12 +57,16 @@ python3Packages.buildPythonPackage (finalAttrs: {
     rm -rf src # this causes some pycache issues
     rm -rf admin/bump_version.py
     export CC_REFERENCE="gcc-${lib.versions.major stdenv.cc.version}"
+
+    substituteInPlace tests/conftest.py \
+      --replace-fail "GCOV = " "GCOV = ['${lib.getExe' libgcc.out "gcov"}'] or"
   '';
 
   nativeCheckInputs = with python3Packages; [
     writableTmpDirAsHomeHook
     pytestCheckHook
     pytest-timeout
+    pytest-xdist
     yaxmldiff
     nox
     requests
