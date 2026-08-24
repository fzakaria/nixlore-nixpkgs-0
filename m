From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] python3Packages.gflanguages: switch to fetchFromGitHub
Date: Mon, 24 Aug 2026 09:34:10 +0000
Message-ID: <556004.patch.8fbb6ebaa476@nixpkgs.nixlore.dev>
In-Reply-To: <556004@nixpkgs.nixlore.dev>
References: <556004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556004/commits/8fbb6ebaa476aebe2a38c6e814bd732cef86c141
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gflanguages/default.nix       | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/gflanguages/default.nix b/pkgs/development/python-modules/gflanguages/default.nix
index a9ab94c90ecc..162a8b14f118 100644
--- a/pkgs/development/python-modules/gflanguages/default.nix
+++ b/pkgs/development/python-modules/gflanguages/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   protobuf,
   pytestCheckHook,
   regex,
@@ -12,14 +12,16 @@
   gfmetadata,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "gflanguages";
   version = "0.7.10";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-d5tSIlJhwlJ/8lwYlfLoPglV57+bNehlnghDwk4nNU0=";
+  src = fetchFromGitHub {
+    owner = "googlefonts";
+    repo = "lang";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-N7hFJ9qvb+i8j7NKGtJivFnrCKBE4tsvBAclrFBGFiw=";
   };
 
   # Relax the dependency on protobuf 3. Other packages in the Google Fonts
@@ -59,11 +61,11 @@ buildPythonPackage rec {
   meta = {
     description = "Python library for Google Fonts language metadata";
     homepage = "https://github.com/googlefonts/lang";
-    changelog = "https://github.com/googlefonts/lang/releases/tag/v${version}";
+    changelog = "https://github.com/googlefonts/lang/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       danc86
       jopejoe1
     ];
   };
-}
+})
