From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.subliminal: fix build
Date: Fri, 29 Aug 2025 22:10:43 +0000
Message-ID: <438404.patch.0b06bea8fef7@nixpkgs.nixlore.dev>
In-Reply-To: <438404@nixpkgs.nixlore.dev>
References: <438404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438404/commits/0b06bea8fef76a2d8296ceb7fa8fd1444e546cec
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/subliminal/default.nix     | 45 +++++++++++--------
 1 file changed, 26 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/subliminal/default.nix b/pkgs/development/python-modules/subliminal/default.nix
index 43fa45173a13..8a53c8a11a89 100644
--- a/pkgs/development/python-modules/subliminal/default.nix
+++ b/pkgs/development/python-modules/subliminal/default.nix
@@ -9,22 +9,23 @@
   chardet,
   click,
   click-option-group,
+  defusedxml,
   dogpile-cache,
-  enzyme,
   guessit,
-  srt,
+  knowit,
+  platformdirs,
   pysubs2,
-  rarfile,
   requests,
-  platformdirs,
-  setuptools,
-  stevedore,
-  tomli,
+  srt,
+  tomlkit,
+
+  hatchling,
+  hatch-vcs,
 
+  colorama,
+  pypandoc,
   pytestCheckHook,
-  pytest-cov-stub,
   pytest-xdist,
-  mypy,
   sympy,
   vcrpy,
 }:
@@ -43,7 +44,10 @@ buildPythonPackage rec {
     hash = "sha256-eAXzD6diep28wCZjWLOZpOX1bnakEldhs2LX5CPu5OI=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
 
   propagatedBuildInputs = [
     babelfish
@@ -51,23 +55,22 @@ buildPythonPackage rec {
     chardet
     click
     click-option-group
+    defusedxml
     dogpile-cache
-    enzyme
     guessit
-    srt
+    knowit
+    platformdirs
     pysubs2
-    rarfile
     requests
-    platformdirs
-    stevedore
-    tomli
+    srt
+    tomlkit
   ];
 
   nativeCheckInputs = [
+    colorama
+    pypandoc
     pytestCheckHook
-    pytest-cov-stub
     pytest-xdist
-    mypy
     sympy
     vcrpy
   ];
@@ -76,9 +79,13 @@ buildPythonPackage rec {
 
   disabledTests = [
     # Tests require network access
+    "cli_cache"
+    "cli_download"
+    "opensubtitles"
+    "test_archives"
+    "test_hash"
     "test_refine"
     "test_scan"
-    "test_hash"
   ];
 
   meta = {
