From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] python3Packages.knowit: 0.5.11 -> 0.6.1
Date: Sat, 15 Aug 2026 04:07:40 +0000
Message-ID: <552880.patch.5703c1ec0ab9@nixpkgs.nixlore.dev>
In-Reply-To: <552880@nixpkgs.nixlore.dev>
References: <552880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552880/commits/5703c1ec0ab9e8ce6acd78ee56a0e5c76c93b18d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ratoaq2/knowit/compare/0.5.11...0.6.1

Changelog: https://github.com/ratoaq2/knowit/releases/tag/0.6.1
---
 .../python-modules/knowit/default.nix         | 24 ++++++++-----------
 1 file changed, 10 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/knowit/default.nix b/pkgs/development/python-modules/knowit/default.nix
index c4c49ebddf0f..7f3bcd9ae8eb 100644
--- a/pkgs/development/python-modules/knowit/default.nix
+++ b/pkgs/development/python-modules/knowit/default.nix
@@ -23,16 +23,16 @@
   requests,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "knowit";
-  version = "0.5.11";
+  version = "0.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ratoaq2";
     repo = "knowit";
-    tag = version;
-    hash = "sha256-JqzCLdXEWZyvqXpeTJRW0zhY+wVcHLuBYrJbuSqfgkg=";
+    tag = finalAttrs.version;
+    hash = "sha256-krrAeroM1eQZXi2onV4FdrKIQdPLkZS+/ypyY0Kc+Pw=";
   };
 
   matroska_test_zip = fetchzip {
@@ -43,12 +43,10 @@ buildPythonPackage rec {
 
   postPatch = ''
     mkdir -p tests/data/videos
-    cp ${matroska_test_zip}/*.mkv tests/data/videos/
+    cp ${finalAttrs.matroska_test_zip}/*.mkv tests/data/videos/
   '';
 
-  build-system = [
-    poetry-core
-  ];
+  build-system = [ poetry-core ];
 
   dependencies = [
     babelfish
@@ -64,10 +62,6 @@ buildPythonPackage rec {
     ];
   };
 
-  pythonImportsCheck = [
-    "knowit"
-  ];
-
   nativeCheckInputs = [
     pytestCheckHook
     ffmpeg
@@ -76,12 +70,14 @@ buildPythonPackage rec {
     requests
   ];
 
+  pythonImportsCheck = [ "knowit" ];
+
   meta = {
-    changelog = "https://github.com/ratoaq2/knowit/releases/tag/${src.tag}";
     description = "Extract metadata from media files";
     homepage = "https://github.com/ratoaq2/knowit";
+    changelog = "https://github.com/ratoaq2/knowit/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ iynaix ];
     mainProgram = "knowit";
   };
-}
+})
