From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apache-orc: 2.3.0 -> 2.3.1
Date: Fri, 17 Jul 2026 01:07:18 +0000
Message-ID: <542767.patch.64b0e245396b@nixpkgs.nixlore.dev>
In-Reply-To: <542767@nixpkgs.nixlore.dev>
References: <542767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542767/commits/64b0e245396b1617a2a859945d3ca9085785a74e
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://orc.apache.org/news/2026/07/16/ORC-2.3.1/
---
 pkgs/by-name/ap/apache-orc/package.nix            | 11 +++--------
 .../ap/apache-orc/protobuf34-nodiscard.patch      | 15 ---------------
 2 files changed, 3 insertions(+), 23 deletions(-)
 delete mode 100644 pkgs/by-name/ap/apache-orc/protobuf34-nodiscard.patch

diff --git a/pkgs/by-name/ap/apache-orc/package.nix b/pkgs/by-name/ap/apache-orc/package.nix
index 42d546715507..215823a668ac 100644
--- a/pkgs/by-name/ap/apache-orc/package.nix
+++ b/pkgs/by-name/ap/apache-orc/package.nix
@@ -27,13 +27,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "apache-orc";
-  version = "2.3.0";
+  version = "2.3.1";
 
   src = fetchFromGitHub {
     owner = "apache";
     repo = "orc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QQdRzwmUF1Qwxg53kJv1Q6yFuHqSrLYwUxKt+6wK9Hs=";
+    hash = "sha256-5pY81SM7BALjPL0e7Iov2QbMcUDd3lNC/99U9yiDKfQ=";
   };
 
   patches = [
@@ -43,11 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
     # <store path>/bin/ld: <store path>/lib/libabsl_raw_hash-set.so.2601.0.0:
     # error adding symbols: DSO missing from command line
     ./cmake-link-abseil.patch
-
-    # Protobuf 34 adds `[[nodiscard]]` to several serialization functions. In
-    # order to avoid these warnings causing build failures, we add handling for
-    # this failure case.
-    ./protobuf34-nodiscard.patch
   ];
 
   nativeBuildInputs = [
@@ -66,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeFeature "CMAKE_BUILD_TYPE" "Release")
     (lib.cmakeBool "BUILD_JAVA" false)
-    (lib.cmakeBool "STOP_BUILD_ON_WARNING" stdenv.hostPlatform.isLinux)
+    (lib.cmakeBool "STOP_BUILD_ON_WARNING" false)
     (lib.cmakeBool "INSTALL_VENDORED_LIBS" false)
   ]
   ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) [
diff --git a/pkgs/by-name/ap/apache-orc/protobuf34-nodiscard.patch b/pkgs/by-name/ap/apache-orc/protobuf34-nodiscard.patch
deleted file mode 100644
index 643b7da2aeca..000000000000
--- a/pkgs/by-name/ap/apache-orc/protobuf34-nodiscard.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/c++/src/ColumnWriter.cc b/c++/src/ColumnWriter.cc
-index 9cdbae0709..d049e91bb1 100644
---- a/c++/src/ColumnWriter.cc
-+++ b/c++/src/ColumnWriter.cc
-@@ -212,7 +212,9 @@
-       }
-     }
-     // write row index to output stream
--    rowIndex->SerializeToZeroCopyStream(indexStream.get());
-+    if (!rowIndex->SerializeToZeroCopyStream(indexStream.get())) {
-+      throw std::logic_error("Failed to write index stream.");
-+    }
- 
-     // construct row index stream
-     proto::Stream stream;
