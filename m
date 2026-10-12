From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.requirements-detector: 1.3.2 -> 1.6.0, unbreak
Date: Mon, 12 Oct 2026 17:19:59 +0000
Message-ID: <573285.patch.dd5589325cf9@nixpkgs.nixlore.dev>
In-Reply-To: <573285@nixpkgs.nixlore.dev>
References: <573285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573285/commits/dd5589325cf99a95f807400c251b29aa444df77b
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../requirements-detector/default.nix         | 31 ++++++-------------
 1 file changed, 10 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/requirements-detector/default.nix b/pkgs/development/python-modules/requirements-detector/default.nix
index 68bba4848ef6..4574ddfcdf3a 100644
--- a/pkgs/development/python-modules/requirements-detector/default.nix
+++ b/pkgs/development/python-modules/requirements-detector/default.nix
@@ -3,44 +3,35 @@
   astroid,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   packaging,
   poetry-core,
   semver,
+  tomli,
   pytestCheckHook,
-  pythonOlder,
   stdenv, # for meta.broken
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "requirements-detector";
-  version = "1.3.2";
+  version = "1.6.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.12";
-
   src = fetchFromGitHub {
     owner = "landscapeio";
     repo = "requirements-detector";
-    tag = version;
-    hash = "sha256-IWVIYDE/5/9sFgOFftRE4nmY0IDJ0oOvvaGMODkozQg=";
+    tag = finalAttrs.version;
+    hash = "sha256-AdKVZUb3MTxh6mRJly0xcCm6ogu83m0IsKcamSUup7M=";
   };
 
-  patches = [
-    # Remove duplicate import, https://github.com/prospector-dev/requirements-detector/pull/53
-    (fetchpatch {
-      name = "remove-import.patch";
-      url = "https://github.com/prospector-dev/requirements-detector/commit/be412669f53a78b3376cac712c84f158fbb1374a.patch";
-      hash = "sha256-IskSs3BZ1pTeqjtCUksC8wL+3fOYqAi7nw/QD0zsie4=";
-    })
-  ];
-
   build-system = [ poetry-core ];
 
+  pythonRelaxDeps = lib.optionals stdenv.hostPlatform.isDarwin [ "astroid" ];
+
   dependencies = [
     astroid
     packaging
     semver
+    tomli
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
@@ -50,11 +41,9 @@ buildPythonPackage rec {
   meta = {
     description = "Python tool to find and list requirements of a Python project";
     homepage = "https://github.com/landscapeio/requirements-detector";
-    changelog = "https://github.com/landscapeio/requirements-detector/releases/tag/${version}";
+    changelog = "https://github.com/landscapeio/requirements-detector/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ kamadorueda ];
     mainProgram = "detect-requirements";
-    # last successful hydra build on darwin was in 2025
-    broken = stdenv.hostPlatform.isDarwin;
   };
-}
+})
