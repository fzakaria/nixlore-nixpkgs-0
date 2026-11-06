From: "LashaKamadadze" <LashaKamadadze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avro-cpp: 1.12.0 -> 1.12.2
Date: Fri, 06 Nov 2026 14:26:50 +0000
Message-ID: <578484.c6687148911@nixpkgs.nixlore.dev>
In-Reply-To: <578484@nixpkgs.nixlore.dev>
References: <578484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578484#issuecomment-6687148911
X-GitHub-Login: LashaKamadadze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks! here's the diff on top of your branch, `git apply` works on dd010d2d6. it gives you `find_package(avro-cpp)` working for consumers, the header fixes for fmt 12, tests back on (13/13), and it removes the 4 old patch files that aren't used anymore.

for the tags:
```
Co-authored-by: L.Kamadadze <254714490+LashaKamadadze@users.noreply.github.com>
Assisted-by: Claude Code (Claude Opus 5.5)
```
diff
```diff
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
diff --git a/pkgs/by-name/av/avro-cpp/0004-remove-boost-system-component.patch b/pkgs/by-name/av/avro-cpp/0004-remove-boost-system-component.patch
deleted file mode 100644
index 1a816e8c7736..000000000000
--- a/pkgs/by-name/av/avro-cpp/0004-remove-boost-system-component.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-Remove boost_system component from find_package
-
-Boost 1.89.0 removed the separate boost_system compiled library.
-The boost::system headers are still available through the core Boost package.
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -79,7 +79,7 @@ endif ()
-
-
- find_package (Boost 1.38 REQUIRED
--    COMPONENTS filesystem iostreams program_options regex system)
-+    COMPONENTS filesystem iostreams program_options regex)
-
- include(FetchContent)
- FetchContent_Declare(
diff --git a/pkgs/by-name/av/avro-cpp/fix-public-headers.patch b/pkgs/by-name/av/avro-cpp/fix-public-headers.patch
new file mode 100644
index 000000000000..7f61ebc57f5e
--- /dev/null
+++ b/pkgs/by-name/av/avro-cpp/fix-public-headers.patch
@@ -0,0 +1,66 @@
+--- a/include/avro/AvroTraits.hh
++++ b/include/avro/AvroTraits.hh
+@@ -23,6 +23,7 @@
+ #include "Types.hh"
+ #include <cstdint>
+ #include <type_traits>
++#include <vector>
+ 
+ /** @file
+  *
+--- a/include/avro/buffer/Buffer.hh
++++ b/include/avro/buffer/Buffer.hh
+@@ -22,6 +22,7 @@
+ #ifndef _WIN32
+ #include <sys/uio.h>
+ #endif
++#include <stdexcept>
+ #include <utility>
+ #include <vector>
+ 
+--- a/include/avro/buffer/BufferStreambuf.hh
++++ b/include/avro/buffer/BufferStreambuf.hh
+@@ -22,6 +22,9 @@
+ #include <utility>
+ 
+ #include "Buffer.hh"
++#include <ios>
++#include <limits>
++#include <streambuf>
+ 
+ /** \file BufferStreambuf.hh
+     \brief streambuf implementation for istream and ostream.
+--- a/include/avro/buffer/BufferStream.hh
++++ b/include/avro/buffer/BufferStream.hh
+@@ -20,6 +20,8 @@
+ #define avro_BufferStream_hh__
+ 
+ #include "BufferStreambuf.hh"
++#include <istream>
++#include <ostream>
+ 
+ /**
+  * \file BufferStream.hh
+--- a/include/avro/Exception.hh
++++ b/include/avro/Exception.hh
+@@ -20,7 +20,7 @@
+ #define avro_Exception_hh__
+ 
+ #include "Config.hh"
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ #include <stdexcept>
+ 
+ namespace avro {
+--- a/include/avro/Layout.hh
++++ b/include/avro/Layout.hh
+@@ -21,7 +21,9 @@
+ 
+ #include "Config.hh"
+ 
++#include <memory>
+ #include <stddef.h>
++#include <vector>
+ 
+ /// \file Layout.hh
+ ///
diff --git a/pkgs/by-name/av/avro-cpp/package.nix b/pkgs/by-name/av/avro-cpp/package.nix
index 4b4532be2673..2681960bc04f 100644
--- a/pkgs/by-name/av/avro-cpp/package.nix
+++ b/pkgs/by-name/av/avro-cpp/package.nix
@@ -14,6 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "avro-c++";
   version = "1.12.2";
 
+  # The release tarball lacks cmake/avro-cpp-config.cmake.in
   src = fetchFromGitHub {
     owner = "apache";
     repo = "avro";
@@ -21,20 +22,41 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-hzUXgOcZbLDH9zqhtrCUQFWtYSE1ty4ucGZz23PMVSk=";
   };
 
-  preConfigure = "cd lang/c++";
-  cmakeFlags = [
-    (lib.cmakeFeature "AVRO_BUILD_TESTS" "OFF")
-  ];
+  sourceRoot = "${finalAttrs.src.name}/lang/c++";
+
+  # Make the public headers compile on their own: fmt/core.h no longer declares
+  # fmt::format in fmt 12, and others use the standard library without including it
+  patches = [ ./fix-public-headers.patch ];
+
+  # CommonsSchemasTests writes next to its data, outside of sourceRoot
+  postUnpack = ''
+    chmod -R u+w "$sourceRoot/../../share"
+  '';
+
+  # Boost 1.89 removed the separate boost_system library.
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail \
+      "find_package (Boost 1.70 REQUIRED CONFIG COMPONENTS system)" \
+      "find_package (Boost 1.70 REQUIRED CONFIG)" \
+      --replace-fail \
+      "target_link_libraries (\''${name} \''${AVRO_LINK_LIB} Boost::system" \
+      "target_link_libraries (\''${name} \''${AVRO_LINK_LIB} Boost::headers"
+
+    substituteInPlace cmake/avro-cpp-config.cmake.in --replace-fail \
+      "find_dependency(Boost 1.70 REQUIRED COMPONENTS system)" \
+      "find_dependency(Boost 1.70 REQUIRED)"
+  '';
 
   nativeBuildInputs = [
     cmake
     python3
-    zlib
   ];
 
+  # All of them are required by the installed CMake config
   propagatedBuildInputs = [
     boost
     fmt
+    zlib
   ];
 
   doCheck = true;
@@ -43,6 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     versionCheckHook
   ];
   doInstallCheck = true;
+  versionCheckProgram = "${placeholder "out"}/bin/avrogencpp";
 
   meta = {
     description = "C++ library which implements parts of the Avro Specification";
```
