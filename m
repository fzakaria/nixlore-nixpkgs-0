From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.raspyrfm-client: 1.2.8 -> 1.2.9
Date: Fri, 31 Oct 2025 15:56:43 +0000
Message-ID: <457285.patch.6c106807ebff@nixpkgs.nixlore.dev>
In-Reply-To: <457285@nixpkgs.nixlore.dev>
References: <457285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457285/commits/6c106807ebffec23352ba5cab4a84b63fe3dfa4b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/markusressel/raspyrfm-client/compare/1.2.8...1.2.9

Changelog: https://github.com/markusressel/raspyrfm-client/releases/tag/1.2.9
---
 .../raspyrfm-client/default.nix               | 39 ++++++-------------
 1 file changed, 12 insertions(+), 27 deletions(-)

diff --git a/pkgs/development/python-modules/raspyrfm-client/default.nix b/pkgs/development/python-modules/raspyrfm-client/default.nix
index 25bd389e83f7..5d5a20ff9589 100644
--- a/pkgs/development/python-modules/raspyrfm-client/default.nix
+++ b/pkgs/development/python-modules/raspyrfm-client/default.nix
@@ -2,51 +2,36 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  setuptools,
-  rstr,
-  python,
+  poetry-core,
+  pytestCheckHook,
+  xeger,
 }:
 
 buildPythonPackage rec {
   pname = "raspyrfm-client";
-  version = "1.2.8";
+  version = "1.2.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "markusressel";
     repo = "raspyrfm-client";
-    tag = "v${version}";
-    hash = "sha256-WiL69bb4h8xVdMYxAVU0NHEfTWyW2NVR86zigsr5dmk=";
+    tag = version;
+    hash = "sha256-+TraMrVoR8GXrjfjJnu1uyyW6KTnu8KrRqAHYU8thFw=";
   };
 
-  # while we may not actually be on master, the script needs a git branch to function
-  # and master here is better than beta or pre-alpha
-  postPatch = ''
-    substituteInPlace ./setup.py \
-      --replace-fail 'subprocess.check_output(["git", "rev-parse", "--abbrev-ref", "HEAD"])' '"master"' \
-      --replace-fail 'GIT_BRANCH.decode()' '"master"' \
-      --replace-fail 'GIT_BRANCH.rstrip()' '"master"'
-  '';
-
-  build-system = [ setuptools ];
+  build-system = [ poetry-core ];
 
   pythonImportsCheck = [ "raspyrfm_client" ];
 
-  nativeCheckInputs = [ rstr ];
-
-  # pytestCheckHook does not auto detect the only test, run manually
-  checkPhase = ''
-    runHook preCheck
-
-    ${python.interpreter} tests/automatic_tests.py
-
-    runHook postCheck
-  '';
+  nativeCheckInputs = [
+    pytestCheckHook
+    xeger
+  ];
 
   meta = {
     description = "Send rc signals with the RaspyRFM module";
     homepage = "https://github.com/markusressel/raspyrfm-client";
-    changelog = "https://github.com/markusressel/raspyrfm-client/releases/tag/v${version}";
+    changelog = "https://github.com/markusressel/raspyrfm-client/releases/tag/${src.tag}";
     maintainers = with lib.maintainers; [ ethancedwards8 ];
   };
 }
