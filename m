From: "llamato" <tguessbacher@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] llvm-mos: Init at 0-unstable-2026-04-23
Date: Mon, 13 Jul 2026 22:31:09 +0000
Message-ID: <541616.patch.961b5dea8c27@nixpkgs.nixlore.dev>
In-Reply-To: <541616@nixpkgs.nixlore.dev>
References: <541616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541616/commits/961b5dea8c27b85d5f507cdeb7b4b34a46f45f65
X-GitHub-Login: Llamato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Add the llvm-mos package
* Include all package outputs and use the CMake setup hook
* Update the package license

Co-authored-by: Quinten Muyllaert <72012305+QuintenMuyllaert@users.noreply.github.com>
Co-authored-by: Piyush Raj <hello@piyushraj.org>
Co-authored-by: Romana <science.zip@protonmail.com>
---
 pkgs/by-name/ll/llvm-mos/package.nix | 86 ++++++++++++++++++++++++++++
 1 file changed, 86 insertions(+)
 create mode 100644 pkgs/by-name/ll/llvm-mos/package.nix

diff --git a/pkgs/by-name/ll/llvm-mos/package.nix b/pkgs/by-name/ll/llvm-mos/package.nix
new file mode 100644
index 000000000000..d95a829ba7ef
--- /dev/null
+++ b/pkgs/by-name/ll/llvm-mos/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  python3,
+  libffi,
+  libxml2,
+  autoPatchelfHook,
+  pkg-config,
+  zlib,
+  SDL2,
+  zmusic,
+  libvpx,
+  libbacktrace,
+  ncurses,
+}:
+
+stdenv.mkDerivation {
+  pname = "llvm-mos";
+  version = "0-unstable-2026-04-23";
+
+  src = fetchFromGitHub {
+    owner = "llvm-mos";
+    repo = "llvm-mos";
+    rev = "9142aebae87d0bf6fc7c55b05a415f2c188b19f3";
+    fetchSubmodules = true;
+    hash = "sha256-nfd1m7FAIzTX+0Fgjv2bhN+YBv0a/6yo2Gm9m9g51qU=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    python3
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    stdenv.cc.cc.lib
+    zlib
+    libxml2
+    libffi
+    SDL2
+    zmusic
+    libvpx
+    libbacktrace
+    ncurses
+  ];
+
+  cmakeDir = "../llvm";
+  cmakeFlags = [
+    "-C"
+    "../clang/cmake/caches/MOS.cmake"
+
+    "-DCMAKE_BUILD_TYPE=Release"
+    "-DLLVM_ENABLE_PROJECTS=clang;lld"
+    "-DLLVM_ENABLE_RUNTIMES="
+    "-DLLVM_BUILD_RUNTIME=OFF"
+    "-DLLVM_INCLUDE_TESTS=OFF"
+    "-DLLVM_INCLUDE_BENCHMARKS=OFF"
+    "-DLLVM_INCLUDE_EXAMPLES=OFF"
+    "-DLLVM_INCLUDE_DOCS=OFF"
+    "-DLLVM_ENABLE_ASSERTIONS=OFF"
+    "-DLLVM_ENABLE_DISTRIBUTION=OFF"
+    "-DLLVM_DISTRIBUTION_COMPONENTS="
+    "-DLLVM_INSTALL_TOOLCHAIN_ONLY=ON"
+  ];
+
+  meta = {
+    description = "LLVM-MOS C compiler for 6502-based systems";
+    homepage = "https://llvm-mos.org/";
+    license =
+      with lib.licenses;
+      AND [
+        ncsa
+        (WITH asl20 llvm-exception)
+      ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ llamato ];
+  };
+}
