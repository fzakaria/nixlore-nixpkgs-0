From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] libpulsar: 3.7.2 -> 4.1.0, move to by-name, cleanup
Date: Mon, 13 Apr 2026 18:13:34 +0000
Message-ID: <509656.patch.f337673a0199@nixpkgs.nixlore.dev>
In-Reply-To: <509656@nixpkgs.nixlore.dev>
References: <509656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509656/commits/f337673a0199366b1ea1ce74fd82c334895bb6c7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/apache/pulsar-client-cpp/compare/v3.7.2...v4.1.0

Changelog:
https://github.com/apache/pulsar-client-cpp/releases/tag/v4.1.0
---
 pkgs/by-name/li/libpulsar/package.nix         | 110 ++++++++++++++++++
 .../libraries/libpulsar/default.nix           |  95 ---------------
 pkgs/top-level/all-packages.nix               |   4 -
 3 files changed, 110 insertions(+), 99 deletions(-)
 create mode 100644 pkgs/by-name/li/libpulsar/package.nix
 delete mode 100644 pkgs/development/libraries/libpulsar/default.nix

diff --git a/pkgs/by-name/li/libpulsar/package.nix b/pkgs/by-name/li/libpulsar/package.nix
new file mode 100644
index 000000000000..40426343b9aa
--- /dev/null
+++ b/pkgs/by-name/li/libpulsar/package.nix
@@ -0,0 +1,110 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  asio_1_32_0,
+  boost,
+  boost186,
+  log4cxx,
+  snappy,
+  zlib,
+  zstd,
+  gtest,
+  cmake,
+  curl,
+  protobuf_21,
+  jsoncpp,
+  openssl,
+  pkg-config,
+
+  asioSupport ? true,
+  log4cxxSupport ? false,
+  snappySupport ? false,
+  zlibSupport ? true,
+  zstdSupport ? true,
+  gtestSupport ? false,
+}:
+
+let
+  protobuf = protobuf_21;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libpulsar";
+  version = "4.1.0";
+
+  src = fetchFromGitHub {
+    owner = "apache";
+    repo = "pulsar-client-cpp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+gGddndiRot2kW7KGuKfWA85mh8e+9PetnEBQvfZB1I=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    protobuf # protoc
+  ]
+  ++ lib.optionals gtestSupport [
+    (lib.getDev gtest)
+  ];
+
+  buildInputs = [
+    curl
+    jsoncpp
+    openssl
+    protobuf
+  ]
+  ++ lib.optionals snappySupport [
+    (lib.getDev snappy)
+  ]
+  ++ lib.optionals zlibSupport [
+    zlib
+  ]
+  ++ lib.optionals zstdSupport [
+    zstd
+  ]
+  ++ lib.optionals log4cxxSupport [
+    log4cxx
+  ]
+  ++ lib.optionals asioSupport [
+    # io_service was removed in 1.33.0
+    asio_1_32_0
+    boost
+  ]
+  ++ lib.optionals (!asioSupport) [
+    # io_service was removed in 1.87.0
+    boost186
+  ];
+
+  strictDeps = true;
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_TESTS" gtestSupport)
+    (lib.cmakeBool "USE_LOG4CXX" log4cxxSupport)
+    # We enable USE_ASIO here so at least we can
+    # have newer boost minus boost::asio
+    (lib.cmakeBool "USE_ASIO" asioSupport)
+  ];
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    echo ${lib.escapeShellArg ''
+      #include <pulsar/Client.h>
+      int main (int argc, char **argv) {
+        pulsar::Client client("pulsar://localhost:6650");
+        return 0;
+      }
+    ''} > test.cc
+    $CXX test.cc -L $out/lib -I $out/include -lpulsar -o test
+  '';
+
+  meta = {
+    description = "Apache Pulsar C++ library";
+    homepage = "https://pulsar.apache.org/docs/next/client-libraries-cpp/";
+    changelog = "https://github.com/apache/pulsar-client-cpp/releases/tag/${finalAttrs.src.tag}";
+    platforms = lib.platforms.all;
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ corbanr ];
+  };
+})
diff --git a/pkgs/development/libraries/libpulsar/default.nix b/pkgs/development/libraries/libpulsar/default.nix
deleted file mode 100644
index 93880415725f..000000000000
--- a/pkgs/development/libraries/libpulsar/default.nix
+++ /dev/null
@@ -1,95 +0,0 @@
-{
-  lib,
-  asioSupport ? true,
-  asio_1_32_0,
-  boost,
-  boost186,
-  log4cxxSupport ? false,
-  log4cxx,
-  snappySupport ? false,
-  snappy,
-  zlibSupport ? true,
-  zlib,
-  zstdSupport ? true,
-  zstd,
-  gtest,
-  gtestSupport ? false,
-  cmake,
-  curl,
-  fetchFromGitHub,
-  protobuf,
-  jsoncpp,
-  openssl,
-  pkg-config,
-  stdenv,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libpulsar";
-  version = "3.7.2";
-
-  src = fetchFromGitHub {
-    owner = "apache";
-    repo = "pulsar-client-cpp";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-3kUyimyv0Si3zUFaIsIVdulzH8l2fxe6BO9a5L6n8I8=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    protobuf # protoc
-  ]
-  ++ lib.optional gtestSupport gtest.dev;
-
-  buildInputs = [
-    jsoncpp
-    openssl
-    curl
-    protobuf
-  ]
-  ++ lib.optional snappySupport snappy.dev
-  ++ lib.optional zlibSupport zlib
-  ++ lib.optional zstdSupport zstd
-  ++ lib.optional log4cxxSupport log4cxx
-  ++ lib.optionals asioSupport [
-    # io_service was removed in 1.33.0
-    asio_1_32_0
-    boost
-  ]
-  ++ lib.optionals (!asioSupport) [
-    # io_service was removed in 1.87.0
-    boost186
-  ];
-
-  strictDeps = true;
-
-  cmakeFlags = [
-    (lib.cmakeBool "BUILD_TESTS" gtestSupport)
-    (lib.cmakeBool "USE_LOG4CXX" log4cxxSupport)
-    # We enable USE_ASIO here so at least we can
-    # have newer boost minus boost::asio
-    (lib.cmakeBool "USE_ASIO" asioSupport)
-  ];
-
-  doInstallCheck = true;
-  installCheckPhase = ''
-    echo ${lib.escapeShellArg ''
-      #include <pulsar/Client.h>
-      int main (int argc, char **argv) {
-        pulsar::Client client("pulsar://localhost:6650");
-        return 0;
-      }
-    ''} > test.cc
-    $CXX test.cc -L $out/lib -I $out/include -lpulsar -o test
-  '';
-
-  meta = {
-    homepage = "https://pulsar.apache.org/docs/next/client-libraries-cpp/";
-    description = "Apache Pulsar C++ library";
-    changelog = "https://github.com/apache/pulsar-client-cpp/releases/tag/v${finalAttrs.version}";
-    platforms = lib.platforms.all;
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ corbanr ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8ff417d307aa..41c691b58039 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6761,10 +6761,6 @@ with pkgs;
     libprom
     ;
 
-  libpulsar = callPackage ../development/libraries/libpulsar {
-    protobuf = protobuf_21;
-  };
-
   libsigcxx = callPackage ../development/libraries/libsigcxx { };
 
   libsigcxx30 = callPackage ../development/libraries/libsigcxx/3.0.nix { };
