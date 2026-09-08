From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.gftools: 0.9991 -> 0.10.0
Date: Tue, 08 Sep 2026 08:57:52 +0000
Message-ID: <561206.patch.ebba512accd3@nixpkgs.nixlore.dev>
In-Reply-To: <561206@nixpkgs.nixlore.dev>
References: <561206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561206/commits/ebba512accd3ce60755b9bc8ddf7390914dce297
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gftools/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/gftools/default.nix b/pkgs/development/python-modules/gftools/default.nix
index d37f9f3ed38c..c96259e94eda 100644
--- a/pkgs/development/python-modules/gftools/default.nix
+++ b/pkgs/development/python-modules/gftools/default.nix
@@ -14,7 +14,6 @@
   coreutils,
   diffenator2,
   ffmpeg-python,
-  fontbakery,
   fontfeatures,
   fontmake,
   fonttools,
@@ -49,6 +48,8 @@
   unidecode,
   vharfbuzz,
   vttlib,
+  gitpython,
+  freetype-py,
   python,
   gitUpdater,
 }:
@@ -59,14 +60,14 @@ let
 in
 buildPythonPackage rec {
   pname = "gftools";
-  version = "0.9991";
+  version = "0.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googlefonts";
     repo = "gftools";
     tag = "v${version}";
-    hash = "sha256-660/sU9aSt1y3iljss82SJT8QTMnVMjjJECIgHA9xso=";
+    hash = "sha256-EpEMvHoSuuptVu/GVk+RFmxa0jE3acg9KUYtUrodHOs=";
   };
 
   postPatch = ''
@@ -160,6 +161,7 @@ buildPythonPackage rec {
     unidecode
     vharfbuzz
     vttlib
+    gitpython
   ]
   ++ fonttools.optional-dependencies.ufo
   ++ fontmake.optional-dependencies.json;
@@ -167,8 +169,8 @@ buildPythonPackage rec {
   optional-dependencies = {
     qa = [
       diffenator2
-      fontbakery
       pycairo
+      freetype-py
     ];
     test = [
       black
