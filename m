From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.setuptools-git-versioning: modernize
Date: Sun, 09 Aug 2026 15:22:12 +0000
Message-ID: <550827.patch.472ae12f2a53@nixpkgs.nixlore.dev>
In-Reply-To: <550827@nixpkgs.nixlore.dev>
References: <550827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550827/commits/472ae12f2a53547aeb785a78e4be803425fcf590
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setuptools-git-versioning/default.nix     | 21 +++++++------------
 1 file changed, 8 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/setuptools-git-versioning/default.nix b/pkgs/development/python-modules/setuptools-git-versioning/default.nix
index d9bd8d9e80b0..103626e60294 100644
--- a/pkgs/development/python-modules/setuptools-git-versioning/default.nix
+++ b/pkgs/development/python-modules/setuptools-git-versioning/default.nix
@@ -2,17 +2,19 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  addBinToPathHook,
   build,
   coverage,
   git,
   packaging,
+  pyprojectVersionPatchHook,
   pytestCheckHook,
   pytest-rerunfailures,
   setuptools,
   tomli-w,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "setuptools-git-versioning";
   version = "3.0.1";
   pyproject = true;
@@ -20,14 +22,11 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "dolfinus";
     repo = "setuptools-git-versioning";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-rAJ9OvSKhQ3sMN5DlUg2tfR42Ae7jjz9en3gfRnXb3I=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'dynamic = ["version"]' 'version = "${version}"'
-  '';
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
 
   build-system = [
     packaging
@@ -42,6 +41,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "setuptools_git_versioning" ];
 
   nativeCheckInputs = [
+    addBinToPathHook
     build
     coverage
     git
@@ -50,11 +50,6 @@ buildPythonPackage rec {
     tomli-w
   ];
 
-  preCheck = ''
-    # so that its built binary is accessible by tests
-    export PATH="$out/bin:$PATH"
-  '';
-
   # limit tests because the full suite takes several minutes to run
   enabledTestMarks = [
     "important"
@@ -69,7 +64,7 @@ buildPythonPackage rec {
     description = "Use git repo data (latest tag, current commit hash, etc) for building a version number according PEP-440";
     mainProgram = "setuptools-git-versioning";
     homepage = "https://github.com/dolfinus/setuptools-git-versioning";
-    changelog = "https://github.com/dolfinus/setuptools-git-versioning/blob/${src.tag}/CHANGELOG.rst";
+    changelog = "https://github.com/dolfinus/setuptools-git-versioning/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
     license = lib.licenses.mit;
   };
-}
+})
