From: "DataHearth" <dev@antoine-langlois.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.scenedetect: 0.6.7.1 -> 0.7
Date: Fri, 17 Jul 2026 09:12:25 +0000
Message-ID: <542867.patch.3c0213ea64e5@nixpkgs.nixlore.dev>
In-Reply-To: <542867@nixpkgs.nixlore.dev>
References: <542867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542867/commits/3c0213ea64e52d8bf3c8aab5eb6bd0690090966c
X-GitHub-Login: DataHearth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Breakthrough/PySceneDetect/releases/tag/v0.7-release

Bump the test resources pin to the current resources-branch HEAD, as the
v0.7 test suite requires goldeneye-vfr-drop3.mp4. Disable the MoviePy
backend test, which needs the optional moviepy dependency that is not
packaged here. The click constraint is now satisfied without relaxing it.

Assisted-by: Claude Code (Claude Opus 4.8)
---
 .../python-modules/scenedetect/default.nix       | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/scenedetect/default.nix b/pkgs/development/python-modules/scenedetect/default.nix
index 81f35e60424d..a2c030f914f9 100644
--- a/pkgs/development/python-modules/scenedetect/default.nix
+++ b/pkgs/development/python-modules/scenedetect/default.nix
@@ -16,29 +16,26 @@ let
   testsResources = fetchFromGitHub {
     owner = "Breakthrough";
     repo = "PySceneDetect";
-    rev = "94389267a344785643980a2e0bb18179dcca01d3";
-    hash = "sha256-7ws7F7CkEJAa0PgfMEOwnpF4Xl2BQCn9+qFQb5MMlZ0=";
+    rev = "a1f226e2f4ec2f8cabb8aa4ac74d5c9d238dec6b";
+    hash = "sha256-7Xp2RsFhswumRzWy+oQPj//u16cygUw5V1Lg5Gs9NZI=";
   };
 in
 buildPythonPackage (finalAttrs: {
   pname = "scenedetect";
-  version = "0.6.7.1";
+  version = "0.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Breakthrough";
     repo = "PySceneDetect";
     tag = "v${finalAttrs.version}-release";
-    hash = "sha256-bLR04wn4O23fHC12ZvWwDI7gLGvMhm+YnBOy4zYMPSM=";
+    hash = "sha256-LvxnbPBWoHGrIWjRVR4aqxCKXeVe17xIbkhAagNa7J4=";
   };
 
   build-system = [
     setuptools
   ];
 
-  pythonRelaxDeps = [
-    "click"
-  ];
   dependencies = [
     av
     click
@@ -55,6 +52,11 @@ buildPythonPackage (finalAttrs: {
     chmod -R +w tests/resources
   '';
 
+  disabledTests = [
+    # Requires the optional MoviePy backend, which is not packaged here.
+    "test_cli_moviepy_accepts_frame_rate_override"
+  ];
+
   nativeCheckInputs = [
     pytestCheckHook
     versionCheckHook
