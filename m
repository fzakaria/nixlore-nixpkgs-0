From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyarrow: refer to arrow-cpp env variables in env
Date: Sun, 15 Feb 2026 10:28:54 +0000
Message-ID: <490620.patch.cc116d811302@nixpkgs.nixlore.dev>
In-Reply-To: <490620@nixpkgs.nixlore.dev>
References: <490620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490620/commits/cc116d8113027a37c58955212cb42c19aa686431
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also move its own env variables into env.
---
 .../python-modules/pyarrow/default.nix        | 37 +++++++++++--------
 1 file changed, 22 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/pyarrow/default.nix b/pkgs/development/python-modules/pyarrow/default.nix
index e1f657ff0aac..9f4366c6685d 100644
--- a/pkgs/development/python-modules/pyarrow/default.nix
+++ b/pkgs/development/python-modules/pyarrow/default.nix
@@ -60,23 +60,30 @@ buildPythonPackage rec {
     pytest-lazy-fixture
   ];
 
-  PYARROW_BUILD_TYPE = "release";
-
-  PYARROW_WITH_DATASET = zero_or_one true;
-  PYARROW_WITH_FLIGHT = zero_or_one arrow-cpp.enableFlight;
-  PYARROW_WITH_HDFS = zero_or_one true;
-  PYARROW_WITH_PARQUET = zero_or_one true;
-  PYARROW_WITH_PARQUET_ENCRYPTION = zero_or_one true;
-  PYARROW_WITH_S3 = zero_or_one arrow-cpp.enableS3;
-  PYARROW_WITH_GCS = zero_or_one arrow-cpp.enableGcs;
-  PYARROW_BUNDLE_ARROW_CPP_HEADERS = zero_or_one false;
+  env = {
+    PYARROW_BUILD_TYPE = "release";
+
+    PYARROW_WITH_DATASET = zero_or_one true;
+    PYARROW_WITH_FLIGHT = zero_or_one arrow-cpp.enableFlight;
+    PYARROW_WITH_HDFS = zero_or_one true;
+    PYARROW_WITH_PARQUET = zero_or_one true;
+    PYARROW_WITH_PARQUET_ENCRYPTION = zero_or_one true;
+    PYARROW_WITH_S3 = zero_or_one arrow-cpp.enableS3;
+    PYARROW_WITH_GCS = zero_or_one arrow-cpp.enableGcs;
+    PYARROW_BUNDLE_ARROW_CPP_HEADERS = zero_or_one false;
+
+    PYARROW_CMAKE_OPTIONS = toString [
+      "-DCMAKE_INSTALL_RPATH=${arrow-cpp}/lib"
+    ];
 
-  PYARROW_CMAKE_OPTIONS = [ "-DCMAKE_INSTALL_RPATH=${ARROW_HOME}/lib" ];
+    ARROW_HOME = arrow-cpp;
+    PARQUET_HOME = arrow-cpp;
 
-  ARROW_HOME = arrow-cpp;
-  PARQUET_HOME = arrow-cpp;
+  }
+  // lib.optionalAttrs doCheck {
+    ARROW_TEST_DATA = arrow-cpp.env.ARROW_TEST_DATA;
+  };
 
-  ARROW_TEST_DATA = lib.optionalString doCheck arrow-cpp.ARROW_TEST_DATA;
   doCheck = true;
 
   dontUseCmakeConfigure = true;
@@ -150,7 +157,7 @@ buildPythonPackage rec {
   disabledTests = [ "GcsFileSystem" ];
 
   preCheck = ''
-    export PARQUET_TEST_DATA="${arrow-cpp.PARQUET_TEST_DATA}"
+    export PARQUET_TEST_DATA="${arrow-cpp.env.PARQUET_TEST_DATA}"
     shopt -s extglob
     rm -r pyarrow/!(conftest.py|tests)
     mv pyarrow/conftest.py pyarrow/tests/parent_conftest.py
