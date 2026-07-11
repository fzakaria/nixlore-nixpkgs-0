From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.pandas-stubs: cleanup
Date: Sat, 11 Jul 2026 21:43:04 +0000
Message-ID: <540866.patch.532669d8009a@nixpkgs.nixlore.dev>
In-Reply-To: <540866@nixpkgs.nixlore.dev>
References: <540866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540866/commits/532669d8009a0933f31974df7f9a9ada7dd4f0ef
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pandas-stubs/default.nix   | 33 +++++++++----------
 1 file changed, 16 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/pandas-stubs/default.nix b/pkgs/development/python-modules/pandas-stubs/default.nix
index afc1fcb17466..4689346e23f3 100644
--- a/pkgs/development/python-modules/pandas-stubs/default.nix
+++ b/pkgs/development/python-modules/pandas-stubs/default.nix
@@ -9,11 +9,8 @@
 
   # dependencies
   numpy,
-  types-pytz,
 
   # tests
-  # pytestCheckHook,
-  pytest9_0CheckHook,
   beautifulsoup4,
   html5lib,
   jinja2,
@@ -23,7 +20,9 @@
   openpyxl,
   pandas,
   pyarrow,
+  pyiceberg,
   pyreadstat,
+  pytestCheckHook,
   python-calamine,
   scipy,
   sqlalchemy,
@@ -33,23 +32,17 @@
   xarray,
   xlsxwriter,
 }:
-let
-  # pytest 9.1 turns non-list/tuple argvalues in @parametrize into
-  # PytestRemovedIn10Warning, which pandas-stubs' warning filter treats
-  # as a fatal error during test collection.
-  # Pin to 9.0 until upstream converts the affected
-  # generators to lists/tuples
-  pytestCheckHook = pytest9_0CheckHook;
-in
-buildPythonPackage rec {
+
+buildPythonPackage (finalAttrs: {
   pname = "pandas-stubs";
   version = "3.0.3.260530";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "pandas-dev";
     repo = "pandas-stubs";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-vPXz4ibNbFE2B14pkGPN5EDAwhA92VgFXzMLR9da6WQ=";
   };
 
@@ -57,11 +50,9 @@ buildPythonPackage rec {
 
   dependencies = [
     numpy
-    types-pytz
   ];
 
   nativeCheckInputs = [
-    pytestCheckHook
     beautifulsoup4
     html5lib
     jinja2
@@ -71,7 +62,10 @@ buildPythonPackage rec {
     openpyxl
     pandas
     pyarrow
+    pyiceberg
     pyreadstat
+    pytestCheckHook
+    python-calamine
     scipy
     sqlalchemy
     tables
@@ -79,7 +73,12 @@ buildPythonPackage rec {
     typing-extensions
     xarray
     xlsxwriter
-    python-calamine
+  ];
+
+  pytestFlags = [
+    # DeprecationWarning: The 'generic' unit for NumPy timedelta is deprecated, and will raise an error in the future.
+    # This includes implicit conversion of bare integers (e.g. `+ 1`).Please use a specific unit instead.
+    "-Wignore::DeprecationWarning"
   ];
 
   disabledTests = [
@@ -117,4 +116,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ malo ];
   };
-}
+})
