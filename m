From: "Chahatpreet Singh" <c@chahat.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.black: 25.1.0 -> 26.5.1
Date: Mon, 08 Jun 2026 20:27:24 +0000
Message-ID: <529649.patch.0a7cb73c1324@nixpkgs.nixlore.dev>
In-Reply-To: <529649@nixpkgs.nixlore.dev>
References: <529649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529649/commits/0a7cb73c13249515a53242e948e4aaad7fa27be8
X-GitHub-Login: singhc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version bump to 26.5.1

Changes to the Nix expression:
 - Removed `click-8.2-compat` patches, as these fixes have now
   been merged upstream.
 - Added `pytokens` to `propagatedBuildInputs`. Upstream introduced
   this as a strict dependency in 25.9.0 to support parsing new Python
   3.14 syntax (like t-strings) when running `black` on older Python
   interpreters.
---
 .../python-modules/black/default.nix          | 25 +++----------------
 1 file changed, 4 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/black/default.nix b/pkgs/development/python-modules/black/default.nix
index ea56257d981f..e2a979f607c1 100644
--- a/pkgs/development/python-modules/black/default.nix
+++ b/pkgs/development/python-modules/black/default.nix
@@ -3,7 +3,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  fetchpatch,
   pytestCheckHook,
   aiohttp,
   click,
@@ -17,38 +16,21 @@
   pathspec,
   parameterized,
   platformdirs,
+  pytokens,
   tokenize-rt,
   uvloop,
 }:
 
 buildPythonPackage rec {
   pname = "black";
-  version = "25.1.0";
+  version = "26.5.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-M0ltXNEiKtczkTUrSujaFSU8Xeibk6gLPiyNmhnsJmY=";
+    hash = "sha256-3TIfZoBTlhgkvMG+HMHfdIstfk+igIawgzHld7AQCnM=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "click-8.2-compat-1.patch";
-      url = "https://github.com/psf/black/commit/14e1de805a5d66744a08742cad32d1660bf7617a.patch";
-      hash = "sha256-fHRlMetE6+09MKkuFNQQr39nIKeNrqwQuBNqfIlP4hc=";
-    })
-    (fetchpatch {
-      name = "click-8.2-compat-2.patch";
-      url = "https://github.com/psf/black/commit/ed64d89faa7c738c4ba0006710f7e387174478af.patch";
-      hash = "sha256-df/J6wiRqtnHk3mAY3ETiRR2G4hWY1rmZMfm2rjP2ZQ=";
-    })
-    (fetchpatch {
-      name = "click-8.2-compat-3.patch";
-      url = "https://github.com/psf/black/commit/b0f36f5b4233ef4cf613daca0adc3896d5424159.patch";
-      hash = "sha256-SGLCxbgrWnAi79IjQOb2H8mD/JDbr2SGfnKyzQsJrOA=";
-    })
-  ];
-
   nativeBuildInputs = [
     hatch-fancy-pypi-readme
     hatch-vcs
@@ -61,6 +43,7 @@ buildPythonPackage rec {
     packaging
     pathspec
     platformdirs
+    pytokens
   ];
 
   optional-dependencies = {
