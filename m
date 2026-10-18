From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiolyric: 2.1.2 -> 2.2.1
Date: Sun, 18 Oct 2026 10:53:26 +0000
Message-ID: <575566.patch.0d8edf874629@nixpkgs.nixlore.dev>
In-Reply-To: <575566@nixpkgs.nixlore.dev>
References: <575566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575566/commits/0d8edf874629be7c9899d43b2f532ea487f7b2a8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/timmo001/aiolyric/releases/tag/2.2.1
---
 .../python-modules/aiolyric/default.nix       | 23 ++++++++-----------
 1 file changed, 10 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/aiolyric/default.nix b/pkgs/development/python-modules/aiolyric/default.nix
index 162258ce6075..c19896e19201 100644
--- a/pkgs/development/python-modules/aiolyric/default.nix
+++ b/pkgs/development/python-modules/aiolyric/default.nix
@@ -5,6 +5,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   packaging,
+  pyprojectVersionPatchHook,
   pytest-asyncio,
   pytestCheckHook,
   setuptools,
@@ -12,29 +13,30 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiolyric";
-  version = "2.1.2";
+  version = "2.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "timmo001";
     repo = "aiolyric";
     tag = finalAttrs.version;
-    hash = "sha256-jIJTQm86PBnLwJlYalEhppU01g02wbu20kpVvP4kXz0=";
+    hash = "sha256-F9mFpwvJrjKEtOIqd481feUVzZdHoC86PALc79FZMYg=";
   };
 
   postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail .dev0 ""
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools==84.0.0" "setuptools"
   '';
 
-  build-system = [
-    setuptools
-  ];
-
   pythonRelaxDeps = [
+    "aiohttp"
     "packaging"
   ];
 
+  build-system = [ setuptools ];
+
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   dependencies = [
     aiohttp
     packaging
@@ -48,11 +50,6 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "aiolyric" ];
 
-  disabledTestPaths = [
-    # _version file is no shipped
-    "tests/test__version.py"
-  ];
-
   meta = {
     description = "Python module for the Honeywell Lyric Platform";
     homepage = "https://github.com/timmo001/aiolyric";
