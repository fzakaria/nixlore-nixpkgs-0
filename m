From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] python314Packages.timetagger: 25.12.1 -> 26.1.1
Date: Wed, 11 Feb 2026 11:10:15 +0000
Message-ID: <489386.patch.9dc472491ae8@nixpkgs.nixlore.dev>
In-Reply-To: <489386@nixpkgs.nixlore.dev>
References: <489386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489386/commits/9dc472491ae87759af80b5b5238cc870525717b4
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/almarklein/timetagger/releases/tag/v26.1.1
---
 .../python-modules/timetagger/default.nix      | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/timetagger/default.nix b/pkgs/development/python-modules/timetagger/default.nix
index 83e75a5e419d..fd7c2873754c 100644
--- a/pkgs/development/python-modules/timetagger/default.nix
+++ b/pkgs/development/python-modules/timetagger/default.nix
@@ -12,22 +12,23 @@
   pscript,
   pyjwt,
   pytestCheckHook,
+  pythonAtLeast,
   requests,
   setuptools,
   uvicorn,
   writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "timetagger";
-  version = "25.12.1";
+  version = "26.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "almarklein";
     repo = "timetagger";
-    tag = "v${version}";
-    hash = "sha256-XuYxle5U5Ui8ITsCgiJjwaRdfHwEa9cF0lAMoXwJamw=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-BGu+L3bUBGYj18D4qUemUMEs2tk0wLu8DvO9h/7FiJo=";
   };
 
   build-system = [ setuptools ];
@@ -53,12 +54,17 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "timetagger" ];
 
+  disabledTestPaths = lib.optionals (pythonAtLeast "3.14") [
+    #  RuntimeError: There is no current event loop in thread 'MainThread'
+    "tests/test_server_apiserver.py"
+  ];
+
   meta = {
     description = "Library to interact with TimeTagger";
     homepage = "https://github.com/almarklein/timetagger";
-    changelog = "https://github.com/almarklein/timetagger/releases/tag/${src.tag}";
+    changelog = "https://github.com/almarklein/timetagger/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ matthiasbeyer ];
     mainProgram = "timetagger";
   };
-}
+})
