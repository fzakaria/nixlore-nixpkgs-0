From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.datafusion: 40.1.0 -> 48.0.0
Date: Fri, 19 Sep 2025 15:39:23 +0000
Message-ID: <444377.patch.13e11d05c318@nixpkgs.nixlore.dev>
In-Reply-To: <444377@nixpkgs.nixlore.dev>
References: <444377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444377/commits/13e11d05c3188f5f7e53767f16eb5c7606e94d43
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/apache/arrow-datafusion-python/compare/40.1.0...48.0.0

Changelog:
https://github.com/apache/arrow-datafusion-python/blob/48.0.0/CHANGELOG.md
---
 .../python-modules/datafusion/default.nix     | 78 ++++++++-----------
 1 file changed, 31 insertions(+), 47 deletions(-)

diff --git a/pkgs/development/python-modules/datafusion/default.nix b/pkgs/development/python-modules/datafusion/default.nix
index 9ea5b128e10d..c9c796b66eb5 100644
--- a/pkgs/development/python-modules/datafusion/default.nix
+++ b/pkgs/development/python-modules/datafusion/default.nix
@@ -1,40 +1,28 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   rustPlatform,
-  pytestCheckHook,
-  libiconv,
-  numpy,
-  protobuf,
+
+  # nativeBuildInputs
   protoc,
+
+  # buildInputs
+  protobuf,
+
+  # dependencies
   pyarrow,
   typing-extensions,
-  pythonOlder,
-}:
-
-let
-  arrow-testing = fetchFromGitHub {
-    name = "arrow-testing";
-    owner = "apache";
-    repo = "arrow-testing";
-    rev = "4d209492d514c2d3cb2d392681b9aa00e6d8da1c";
-    hash = "sha256-IkiCbuy0bWyClPZ4ZEdkEP7jFYLhM7RCuNLd6Lazd4o=";
-  };
 
-  parquet-testing = fetchFromGitHub {
-    name = "parquet-testing";
-    owner = "apache";
-    repo = "parquet-testing";
-    rev = "50af3d8ce206990d81014b1862e5ce7380dc3e08";
-    hash = "sha256-edyv/r5olkj09aHtm8LHZY0b3jUtLNUcufwI41qKYaY=";
-  };
-in
+  # tests
+  numpy,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
 
 buildPythonPackage rec {
   pname = "datafusion";
-  version = "40.1.0";
+  version = "48.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -42,13 +30,14 @@ buildPythonPackage rec {
     owner = "apache";
     repo = "arrow-datafusion-python";
     tag = version;
-    hash = "sha256-5WOSlx4XW9zO6oTY16lWQElShLv0ubflVPfSSEGrFgg=";
+    # Fetch arrow-testing and parquet-testing (tests assets)
+    fetchSubmodules = true;
+    hash = "sha256-9IOkb31f4nFo9mWTr+z5ZG8xSXIZSgW3vCBgLaGxpfI=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    name = "datafusion-cargo-deps";
-    inherit src;
-    hash = "sha256-xUpchV4UFEX1HkCpClOwxnEfGLVlOIX4UmzYKiUth9U=";
+    inherit pname src version;
+    hash = "sha256-P9NFvhHAGgYIi36CHEPZPr8hmMNp5zrCcmE7NHx51k4=";
   };
 
   nativeBuildInputs = with rustPlatform; [
@@ -59,9 +48,6 @@ buildPythonPackage rec {
 
   buildInputs = [
     protobuf
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    libiconv
   ];
 
   dependencies = [
@@ -70,28 +56,26 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    pytestCheckHook
     numpy
+    pytest-asyncio
+    pytestCheckHook
   ];
 
-  pythonImportsCheck = [ "datafusion" ];
-
-  pytestFlags = [
-    "--pyargs"
-    pname
+  pythonImportsCheck = [
+    "datafusion"
+    "datafusion._internal"
   ];
 
   preCheck = ''
-    pushd $TMPDIR
-    ln -s ${arrow-testing} ./testing
-    ln -s ${parquet-testing} ./parquet
+    rm -rf python/datafusion
   '';
 
-  postCheck = ''
-    popd
-  '';
+  disabledTests = [
+    # Exception: DataFusion error (requires internet access)
+    "test_register_http_csv"
+  ];
 
-  meta = with lib; {
+  meta = {
     description = "Extensible query execution framework";
     longDescription = ''
       DataFusion is an extensible query execution framework, written in Rust,
@@ -99,7 +83,7 @@ buildPythonPackage rec {
     '';
     homepage = "https://arrow.apache.org/datafusion/";
     changelog = "https://github.com/apache/arrow-datafusion-python/blob/${version}/CHANGELOG.md";
-    license = with licenses; [ asl20 ];
-    maintainers = with maintainers; [ cpcloud ];
+    license = with lib.licenses; [ asl20 ];
+    maintainers = with lib.maintainers; [ cpcloud ];
   };
 }
