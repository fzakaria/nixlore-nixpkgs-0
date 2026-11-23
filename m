From: "Sachin Sankar" <mail.sachinsankar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] arrow-cpp, pyarrow: remove comments
Date: Mon, 23 Nov 2026 08:22:12 +0000
Message-ID: <592017.patch.fcdd6f64be95@nixpkgs.nixlore.dev>
In-Reply-To: <592017@nixpkgs.nixlore.dev>
References: <592017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592017/commits/fcdd6f64be950aa6061731a312a4943d344c6479
X-GitHub-Login: sachin-sankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arrow-cpp/package.nix               | 4 ++--
 pkgs/development/python-modules/pyarrow/default.nix | 3 ---
 2 files changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ar/arrow-cpp/package.nix b/pkgs/by-name/ar/arrow-cpp/package.nix
index 519945c2982f..6b711ac6a379 100644
--- a/pkgs/by-name/ar/arrow-cpp/package.nix
+++ b/pkgs/by-name/ar/arrow-cpp/package.nix
@@ -192,10 +192,10 @@ stdenv.mkDerivation (finalAttrs: {
     protobuf # substrait requires protobuf
     rapidjson
     re2
-    simdjson # arrow 26 requires it when ARROW_PARQUET or ARROW_JSON is on
+    simdjson
     snappy
     thrift
-    uriparser # required by core Arrow in 26+ (arrow::util::Uri)
+    uriparser
     utf8proc
     zlib
     zstd
diff --git a/pkgs/development/python-modules/pyarrow/default.nix b/pkgs/development/python-modules/pyarrow/default.nix
index ca475bb79f2e..7c8900e74777 100644
--- a/pkgs/development/python-modules/pyarrow/default.nix
+++ b/pkgs/development/python-modules/pyarrow/default.nix
@@ -75,9 +75,6 @@ buildPythonPackage rec {
     PYARROW_WITH_S3 = zero_or_one arrow-cpp.enableS3;
     PYARROW_WITH_GCS = zero_or_one arrow-cpp.enableGcs;
 
-    # scikit-build-core build backend; PYARROW_CMAKE_OPTIONS is no longer
-    # supported (deprecated with the 24.0.0 migration to scikit-build-core),
-    # extra CMake arguments go through CMAKE_ARGS instead.
     CMAKE_ARGS = "-DPYARROW_BUNDLE_ARROW_CPP=OFF -DCMAKE_INSTALL_RPATH=${arrow-cpp}/lib";
 
     ARROW_HOME = arrow-cpp;
