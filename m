From: "Robert Medeiros" <robert@crimeminister.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] overturemaps: 1.0.2 -> 2.1.0
Date: Sat, 07 Nov 2026 05:00:15 +0000
Message-ID: <584278.patch.3450820226c9@nixpkgs.nixlore.dev>
In-Reply-To: <584278@nixpkgs.nixlore.dev>
References: <584278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584278/commits/3450820226c9213681dfaf6d9e9b5c99008dc2f3
X-GitHub-Login: crimeminister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ov/overturemaps/package.nix | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ov/overturemaps/package.nix b/pkgs/by-name/ov/overturemaps/package.nix
index 23ce371481a0..4957139184fd 100644
--- a/pkgs/by-name/ov/overturemaps/package.nix
+++ b/pkgs/by-name/ov/overturemaps/package.nix
@@ -6,12 +6,12 @@
 
 python3Packages.buildPythonPackage (finalAttrs: {
   pname = "overturemaps";
-  version = "1.0.2";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-6SNV3MKWHaDOlauYN6WfLRW8w1e+UdDEFc6rPYEvyX0=";
+    hash = "sha256-QbOh4yTT8M/M8CEiiLVE8JZXIsYBJh7hez8ZEk16I60=";
   };
 
   nativeBuildInputs = with python3Packages; [
@@ -21,7 +21,6 @@ python3Packages.buildPythonPackage (finalAttrs: {
   dependencies = with python3Packages; [
     click
     colorama
-    geopandas
     numpy
     orjson
     pyarrow
@@ -30,6 +29,12 @@ python3Packages.buildPythonPackage (finalAttrs: {
     tqdm
   ];
 
+  optional-dependencies = with python3Packages; {
+    geopandas = [
+      geopandas
+    ];
+  };
+
   pythonImportsCheck = [ "overturemaps" ];
 
   preCheck = ''
@@ -44,9 +49,13 @@ python3Packages.buildPythonPackage (finalAttrs: {
     "tests/test_releases.py"
   ];
 
-  nativeCheckInputs = with python3Packages; [
-    pytestCheckHook
-  ];
+  nativeCheckInputs =
+    with python3Packages;
+    [
+      pytest-mock
+      pytestCheckHook
+    ]
+    ++ finalAttrs.passthru.optional-dependencies.geopandas;
 
   meta = {
     description = "Official command-line tool of the Overture Maps Foundation";
