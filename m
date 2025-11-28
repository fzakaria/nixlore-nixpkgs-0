From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.georss-client: modernize
Date: Fri, 28 Nov 2025 18:56:18 +0000
Message-ID: <466023.patch.b77990fcea2d@nixpkgs.nixlore.dev>
In-Reply-To: <466023@nixpkgs.nixlore.dev>
References: <466023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466023/commits/b77990fcea2ddba86dc8696ba7dd6b7d5652abb2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3dd9929761230a0359b4d3ec0d3517d4d02dd4db)
---
 .../python-modules/georss-client/default.nix  | 29 ++++++++++---------
 1 file changed, 16 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/georss-client/default.nix b/pkgs/development/python-modules/georss-client/default.nix
index 77660982bcaf..3f82bec578e0 100644
--- a/pkgs/development/python-modules/georss-client/default.nix
+++ b/pkgs/development/python-modules/georss-client/default.nix
@@ -1,14 +1,19 @@
 {
   lib,
   buildPythonPackage,
-  dateparser,
   fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  dateparser,
   haversine,
-  pytestCheckHook,
-  pythonOlder,
   requests,
-  setuptools,
   xmltodict,
+
+  # tests
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -16,8 +21,6 @@ buildPythonPackage rec {
   version = "0.18";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "exxamalte";
     repo = "python-georss-client";
@@ -25,25 +28,25 @@ buildPythonPackage rec {
     hash = "sha256-KtndXsNvmjSGwqfKqkGAimHbapIC3I0yi4JuDh6cMzs=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
+    dateparser
     haversine
-    xmltodict
     requests
-    dateparser
+    xmltodict
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "georss_client" ];
 
-  meta = with lib; {
+  meta = {
     broken = lib.versionAtLeast xmltodict.version "1";
     description = "Python library for accessing GeoRSS feeds";
     homepage = "https://github.com/exxamalte/python-georss-client";
     changelog = "https://github.com/exxamalte/python-georss-client/releases/tag/${src.tag}";
-    license = with licenses; [ asl20 ];
-    maintainers = with maintainers; [ fab ];
+    license = with lib.licenses; [ asl20 ];
+    maintainers = with lib.maintainers; [ fab ];
   };
 }
