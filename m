From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apache-orc: explicitly specify C++17 for abseil-cpp
Date: Fri, 24 Jul 2026 21:56:28 +0000
Message-ID: <545413.patch.edadff5d41aa@nixpkgs.nixlore.dev>
In-Reply-To: <545413@nixpkgs.nixlore.dev>
References: <545413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545413/commits/edadff5d41aad386edddf9561e9186591507d8a4
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

abseil exposes different interfaces depending on what is available in
`std` in a given C++ standard. gcc 16 defaults to C++20, thus causing
the default abseil-cpp to expose a different interface than the one
apache-orc (built with C++17) expects. this leads to a
great deal of "error: 'partial_ordering' has not been declared in 'std'"
and similar originating from abseil's types/compare.h. thus, we
explicitly override abseil to specify the desired C++ standard. this
happens through protobuf as abseil-cpp is in its propagatedBuildInputs.
---
 pkgs/by-name/ap/apache-orc/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/apache-orc/package.nix b/pkgs/by-name/ap/apache-orc/package.nix
index 417dbc034790..c4904f6629c9 100644
--- a/pkgs/by-name/ap/apache-orc/package.nix
+++ b/pkgs/by-name/ap/apache-orc/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   fetchurl,
   cmake,
+  abseil-cpp,
   gtest,
   lz4,
   protobuf,
@@ -13,6 +14,11 @@
 }:
 
 let
+  # This standard needs to match the version that orc uses, or compilation
+  # fails if the C++ standard version is different from the compiler's default.
+  # https://github.com/apache/orc/blob/3738b82366ba64cacae450e7e0e1702c66148afe/CMakeLists.txt#L108
+  protobuf' = protobuf.override { abseil-cpp = abseil-cpp.override { cxxStandard = "17"; }; };
+
   orc-format =
     let
       version = "1.1.1";
@@ -52,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     gtest
     lz4
-    protobuf
+    protobuf'
     snappy
     zlib
     zstd
@@ -75,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     GTEST_HOME = gtest.dev;
     LZ4_HOME = lz4;
     ORC_FORMAT_URL = orc-format;
-    PROTOBUF_HOME = protobuf.full; # Configure script expects to find both executables and headers at this path.
+    PROTOBUF_HOME = protobuf'.full; # Configure script expects to find both executables and headers at this path.
     SNAPPY_HOME = snappy.dev;
     ZLIB_HOME = zlib.dev;
     ZSTD_HOME = zstd.dev;
