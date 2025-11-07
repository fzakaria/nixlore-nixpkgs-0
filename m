From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] avro-cpp: 1.12.0 -> 1.12.1
Date: Fri, 07 Nov 2025 05:39:18 +0000
Message-ID: <459368.patch.3c022bce2a39@nixpkgs.nixlore.dev>
In-Reply-To: <459368@nixpkgs.nixlore.dev>
References: <459368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459368/commits/3c022bce2a39654599d99804a1a2220c1cdb120a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/apache/avro/compare/release-1.12.0...release-1.12.1
---
 .../0001-get-rid-of-fmt-fetchcontent.patch    | 21 ------------------
 .../0002-fix-fmt-name-formatter.patch         | 11 ----------
 .../0003-fix-fmt-type-formatter.patch         | 11 ----------
 pkgs/by-name/av/avro-cpp/package.nix          | 22 +++++++++----------
 4 files changed, 10 insertions(+), 55 deletions(-)
 delete mode 100644 pkgs/by-name/av/avro-cpp/0001-get-rid-of-fmt-fetchcontent.patch
 delete mode 100644 pkgs/by-name/av/avro-cpp/0002-fix-fmt-name-formatter.patch
 delete mode 100644 pkgs/by-name/av/avro-cpp/0003-fix-fmt-type-formatter.patch

diff --git a/pkgs/by-name/av/avro-cpp/0001-get-rid-of-fmt-fetchcontent.patch b/pkgs/by-name/av/avro-cpp/0001-get-rid-of-fmt-fetchcontent.patch
deleted file mode 100644
index 09ff008d332c..000000000000
--- a/pkgs/by-name/av/avro-cpp/0001-get-rid-of-fmt-fetchcontent.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 19059a41b..6e3ae0ad7 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -82,15 +82,7 @@ endif ()
- find_package (Boost 1.38 REQUIRED
-     COMPONENTS filesystem iostreams program_options regex system)
- 
--include(FetchContent)
--FetchContent_Declare(
--        fmt
--        GIT_REPOSITORY  https://github.com/fmtlib/fmt.git
--        GIT_TAG         10.2.1
--        GIT_PROGRESS    TRUE
--        USES_TERMINAL_DOWNLOAD TRUE
--)
--FetchContent_MakeAvailable(fmt)
-+find_package(fmt REQUIRED)
- 
- find_package(Snappy)
- if (SNAPPY_FOUND)
diff --git a/pkgs/by-name/av/avro-cpp/0002-fix-fmt-name-formatter.patch b/pkgs/by-name/av/avro-cpp/0002-fix-fmt-name-formatter.patch
deleted file mode 100644
index 9fc82840b61b..000000000000
--- a/pkgs/by-name/av/avro-cpp/0002-fix-fmt-name-formatter.patch
+++ /dev/null
@@ -1,11 +0,0 @@
-diff --git a/include/avro/Node.hh b/include/avro/Node.hh
---- a/include/avro/Node.hh
-+++ b/include/avro/Node.hh
-@@ -219,7 +219,7 @@ template<>
- struct fmt::formatter<avro::Name> : fmt::formatter<std::string> {
-     template<typename FormatContext>
--    auto format(const avro::Name &n, FormatContext &ctx) {
-+    auto format(const avro::Name &n, FormatContext &ctx) const {
-         return fmt::formatter<std::string>::format(n.fullname(), ctx);
-     }
- };
\ No newline at end of file
diff --git a/pkgs/by-name/av/avro-cpp/0003-fix-fmt-type-formatter.patch b/pkgs/by-name/av/avro-cpp/0003-fix-fmt-type-formatter.patch
deleted file mode 100644
index cb13eb4cb915..000000000000
--- a/pkgs/by-name/av/avro-cpp/0003-fix-fmt-type-formatter.patch
+++ /dev/null
@@ -1,11 +0,0 @@
-diff --git a/include/avro/Types.hh b/include/avro/Types.hh
---- a/include/avro/Types.hh
-+++ b/include/avro/Types.hh
-@@ -113,7 +113,7 @@ template<>
- struct fmt::formatter<avro::Type> : fmt::formatter<std::string> {
-     template<typename FormatContext>
--    auto format(avro::Type t, FormatContext &ctx) {
-+    auto format(avro::Type t, FormatContext &ctx) const {
-         return fmt::formatter<std::string>::format(avro::toString(t), ctx);
-     }
- };
\ No newline at end of file
diff --git a/pkgs/by-name/av/avro-cpp/package.nix b/pkgs/by-name/av/avro-cpp/package.nix
index df6a4b80d39c..b4e789459273 100644
--- a/pkgs/by-name/av/avro-cpp/package.nix
+++ b/pkgs/by-name/av/avro-cpp/package.nix
@@ -1,30 +1,27 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   cmake,
   boost,
   python3,
   fmt,
   versionCheckHook,
+  zlib,
 }:
 
 stdenv.mkDerivation rec {
   pname = "avro-c++";
-  version = "1.12.0";
+  version = "1.12.1";
 
-  src = fetchurl {
-    url = "mirror://apache/avro/avro-${version}/cpp/avro-cpp-${version}.tar.gz";
-    hash = "sha256-8u33cSanWw7BrRZncr4Fg1HOo9dESL5+LO8gBQwPmKs=";
+  src = fetchFromGitHub {
+    owner = "apache";
+    repo = "avro";
+    tag = "release-${version}";
+    hash = "sha256-o1eZgvj3oYIofmmCdBJtCnErZx5srXGo0rVLAMhfwso=";
   };
 
-  # TODO: remove fmt formatter patches when updating to next version
-  # Patches exist upstream but don't apply cleanly.
-  patches = [
-    ./0001-get-rid-of-fmt-fetchcontent.patch
-    ./0002-fix-fmt-name-formatter.patch
-    ./0003-fix-fmt-type-formatter.patch
-  ];
+  sourceRoot = "${src.name}/lang/c++";
 
   nativeBuildInputs = [
     cmake
@@ -34,6 +31,7 @@ stdenv.mkDerivation rec {
   propagatedBuildInputs = [
     boost
     fmt
+    zlib
   ];
 
   doCheck = true;
