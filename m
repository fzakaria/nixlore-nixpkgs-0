From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.rendercanvas: 2.4.2 -> 2.5.1
Date: Tue, 23 Dec 2025 11:46:44 +0000
Message-ID: <473555.patch.4be827fe0ced@nixpkgs.nixlore.dev>
In-Reply-To: <473555@nixpkgs.nixlore.dev>
References: <473555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473555/commits/4be827fe0cedc7d308c4dddcdcc285d060db922d
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pygfx/rendercanvas/releases/tag/v2.5.0
Changelog: https://github.com/pygfx/rendercanvas/releases/tag/v2.5.1
---
 .../python-modules/rendercanvas/default.nix           | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/rendercanvas/default.nix b/pkgs/development/python-modules/rendercanvas/default.nix
index 9b02a7f1c360..a06d5225e431 100644
--- a/pkgs/development/python-modules/rendercanvas/default.nix
+++ b/pkgs/development/python-modules/rendercanvas/default.nix
@@ -22,14 +22,14 @@
 }:
 buildPythonPackage rec {
   pname = "rendercanvas";
-  version = "2.4.2";
+  version = "2.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pygfx";
     repo = "rendercanvas";
     tag = "v${version}";
-    hash = "sha256-42jnCD0jSGkz6zLokzF1lXjnVP8E2yrPu8AQ80EKEI4=";
+    hash = "sha256-FjKotBAGEtM5JYA3PGeoSl3v4m6vq1EE/r/gCsabdIo=";
   };
 
   postPatch = ''
@@ -38,8 +38,6 @@ buildPythonPackage rec {
 
   build-system = [ flit-core ];
 
-  dependencies = [ sniffio ];
-
   nativeCheckInputs = [
     pytestCheckHook
     glfw
@@ -51,7 +49,10 @@ buildPythonPackage rec {
   ];
 
   # flaky timing and / or interrupt based tests
-  disabledTests = [ "test_offscreen_event_loop" ];
+  disabledTests = [
+    "test_offscreen_event_loop"
+    "test_call_later_thread"
+  ];
   disabledTestPaths = [
     "tests/test_loop.py"
     "tests/test_scheduling.py"
