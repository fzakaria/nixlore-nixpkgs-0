From: "XBagon" <xbagon@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.scenedetect: 0.6.6 -> 0.6.7.1
Date: Thu, 05 Feb 2026 19:23:36 +0000
Message-ID: <487394.patch.f454b9f0fb32@nixpkgs.nixlore.dev>
In-Reply-To: <487394@nixpkgs.nixlore.dev>
References: <487394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487394/commits/f454b9f0fb3226cf96d7153d4ab47520c087f350
X-GitHub-Login: XBagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scenedetect/default.nix    | 23 +++++++++++--------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/scenedetect/default.nix b/pkgs/development/python-modules/scenedetect/default.nix
index e3f66fa3e6a3..81f35e60424d 100644
--- a/pkgs/development/python-modules/scenedetect/default.nix
+++ b/pkgs/development/python-modules/scenedetect/default.nix
@@ -20,20 +20,25 @@ let
     hash = "sha256-7ws7F7CkEJAa0PgfMEOwnpF4Xl2BQCn9+qFQb5MMlZ0=";
   };
 in
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "scenedetect";
-  version = "0.6.6";
+  version = "0.6.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Breakthrough";
     repo = "PySceneDetect";
-    tag = "v${version}-release";
-    hash = "sha256-G5NLk6eOpclfrzzHad2KT3uZqydSJU0oF/4L2NIdZe0=";
+    tag = "v${finalAttrs.version}-release";
+    hash = "sha256-bLR04wn4O23fHC12ZvWwDI7gLGvMhm+YnBOy4zYMPSM=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    setuptools
+  ];
 
+  pythonRelaxDeps = [
+    "click"
+  ];
   dependencies = [
     av
     click
@@ -43,9 +48,7 @@ buildPythonPackage rec {
     tqdm
   ];
 
-  pythonImportsCheck = [
-    "scenedetect"
-  ];
+  pythonImportsCheck = [ "scenedetect" ];
 
   preCheck = ''
     cp -r ${testsResources}/tests/resources tests/
@@ -62,9 +65,9 @@ buildPythonPackage rec {
   meta = {
     description = "Python and OpenCV-based scene cut/transition detection program & library";
     homepage = "https://www.scenedetect.com";
-    changelog = "https://github.com/Breakthrough/PySceneDetect/releases/tag/v${version}-release";
+    changelog = "https://github.com/Breakthrough/PySceneDetect/releases/tag/${finalAttrs.src.tag}";
     mainProgram = "scenedetect";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ DataHearth ];
   };
-}
+})
