From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lzhl: init at 1.0-unstable-2025-03-16
Date: Mon, 06 Jul 2026 02:20:39 +0000
Message-ID: <538845.patch.0e02f924fb18@nixpkgs.nixlore.dev>
In-Reply-To: <538845@nixpkgs.nixlore.dev>
References: <538845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538845/commits/0e02f924fb1852811719303d9895183d8b561e77
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6-luna)
---
 pkgs/by-name/lz/lzhl/CMakeLists.txt       | 15 +++++++
 pkgs/by-name/lz/lzhl/lzhl-config.cmake.in |  5 +++
 pkgs/by-name/lz/lzhl/package.nix          | 49 +++++++++++++++++++++++
 3 files changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/lz/lzhl/CMakeLists.txt
 create mode 100644 pkgs/by-name/lz/lzhl/lzhl-config.cmake.in
 create mode 100644 pkgs/by-name/lz/lzhl/package.nix

diff --git a/pkgs/by-name/lz/lzhl/CMakeLists.txt b/pkgs/by-name/lz/lzhl/CMakeLists.txt
new file mode 100644
index 000000000000..cc59c415740c
--- /dev/null
+++ b/pkgs/by-name/lz/lzhl/CMakeLists.txt
@@ -0,0 +1,15 @@
+cmake_minimum_required(VERSION 3.14)
+project(lzhl LANGUAGES CXX)
+add_library(lzhl STATIC
+  Huff.cpp Lz.cpp Lzhl.cpp
+)
+target_include_directories(lzhl PUBLIC
+  $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}>
+  $<INSTALL_INTERFACE:include/CompLibHeader>
+)
+install(TARGETS lzhl
+  ARCHIVE DESTINATION lib
+)
+install(FILES _huff.h _lz.h _lzhl.h lzhl.h
+  DESTINATION include/CompLibHeader
+)
diff --git a/pkgs/by-name/lz/lzhl/lzhl-config.cmake.in b/pkgs/by-name/lz/lzhl/lzhl-config.cmake.in
new file mode 100644
index 000000000000..c6a8fa777cc7
--- /dev/null
+++ b/pkgs/by-name/lz/lzhl/lzhl-config.cmake.in
@@ -0,0 +1,5 @@
+add_library(liblzhl STATIC IMPORTED)
+set_target_properties(liblzhl PROPERTIES
+  IMPORTED_LOCATION "@out@/lib/liblzhl.a"
+  INTERFACE_INCLUDE_DIRECTORIES "@out@/include/CompLibHeader"
+)
diff --git a/pkgs/by-name/lz/lzhl/package.nix b/pkgs/by-name/lz/lzhl/package.nix
new file mode 100644
index 000000000000..8b5d90486bba
--- /dev/null
+++ b/pkgs/by-name/lz/lzhl/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation {
+  pname = "lzhl";
+  version = "1.0-unstable-2025-03-16";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "TheSuperHackers";
+    repo = "lzhl-1.0";
+    rev = "dfd96e2ca64adaddb35dd4ebadd6add7d5586783";
+    hash = "sha256-xGWZ/z19x0hFdE5A34s0TMQlZX0lPwaLflOIQOTB2Yg=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  preConfigure = ''
+    cp ${./CMakeLists.txt} CMakeLists.txt
+  '';
+
+  postInstall = ''
+    mkdir -p $out/lib/cmake/lzhl
+    cp ${./lzhl-config.cmake.in} $out/lib/cmake/lzhl/lzhl-config.cmake
+    substituteInPlace $out/lib/cmake/lzhl/lzhl-config.cmake \
+      --replace-fail '@out@' "$out"
+  '';
+
+  meta = {
+    description = "LZH-style decompression library";
+    longDescription = ''
+      Port of the LZH decompression algorithm used by Command & Conquer:
+      Generals for reading compressed game assets. Extracted from the
+      original Generals decompression code and packaged as a standalone
+      library for cross-platform use.
+    '';
+    homepage = "https://github.com/TheSuperHackers/lzhl-1.0";
+    changelog = "https://github.com/TheSuperHackers/lzhl-1.0/commits/main";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ ];
+    platforms = lib.platforms.all;
+  };
+}
