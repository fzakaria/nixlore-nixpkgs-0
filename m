From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylance: 13.0.0 -> 14.0.0
Date: Mon, 26 Oct 2026 13:13:16 +0000
Message-ID: <579214.patch.277b1f2cd86b@nixpkgs.nixlore.dev>
In-Reply-To: <579214@nixpkgs.nixlore.dev>
References: <579214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579214/commits/277b1f2cd86b387a5dae2b63bcd3d71fd31a1cbd
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lance-format/lance/compare/v13.0.0...v14.0.0

Changelog: https://github.com/lance-format/lance/releases/tag/v14.0.0
---
 pkgs/development/python-modules/pylance/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pylance/default.nix b/pkgs/development/python-modules/pylance/default.nix
index bc471b9f993c..7432de667fc9 100644
--- a/pkgs/development/python-modules/pylance/default.nix
+++ b/pkgs/development/python-modules/pylance/default.nix
@@ -22,6 +22,7 @@
   torch,
 
   # tests
+  cacert,
   datafusion,
   duckdb,
   ml-dtypes,
@@ -36,7 +37,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pylance";
-  version = "13.0.0";
+  version = "14.0.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -44,7 +45,7 @@ buildPythonPackage (finalAttrs: {
     owner = "lancedb";
     repo = "lance";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3Z3tTWe60/4RJU/3R7rXH77MSgtyScL3pussNXbXlW0=";
+    hash = "sha256-44R8EEeLD4L7HEr6elHbFAr0647oVpOy78O6TAYczmg=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/python";
@@ -56,7 +57,7 @@ buildPythonPackage (finalAttrs: {
       src
       sourceRoot
       ;
-    hash = "sha256-xt1VN0Q5Y60SslhppwHaC7nI7DXG75bNDib3nWSyupc=";
+    hash = "sha256-rkyD5Y0bFuwVcoey3mnAB3JGdIsVK8ENTqZH2EjwFZk=";
   };
 
   # `lance-linalg`'s AVX-512 VNNI u8-distance kernels call `_mm512_dpbusd_epi32` /
@@ -124,6 +125,8 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "lance" ];
 
   nativeCheckInputs = [
+    # reqwest panics with "No CA certificates were loaded from the system" otherwise
+    cacert
     datafusion
     duckdb
     ml-dtypes
