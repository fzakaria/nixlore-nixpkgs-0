From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnoise: fix cross build and install layout
Date: Fri, 02 Jan 2026 19:04:40 +0000
Message-ID: <476336.patch.222ff40cdbe6@nixpkgs.nixlore.dev>
In-Reply-To: <476336@nixpkgs.nixlore.dev>
References: <476336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476336/commits/222ff40cdbe61fce7c5b1d4cd3204396617f9e03
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ensure CMake runs on the build machine in cross builds.

Upstream installs libraries into the bindir; move shared libraries and MinGW

import libraries (*.dll.a) into $out/lib so consumers can link reliably.

Allow Windows in meta.platforms.
---
 pkgs/by-name/li/libnoise/package.nix | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libnoise/package.nix b/pkgs/by-name/li/libnoise/package.nix
index 14f847fd5900..4596a5465a29 100644
--- a/pkgs/by-name/li/libnoise/package.nix
+++ b/pkgs/by-name/li/libnoise/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  buildPackages,
   fetchFromGitHub,
   cmake,
 }:
@@ -21,16 +22,34 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace CMakeLists.txt --replace-fail "cmake_minimum_required(VERSION 3.0)" "cmake_minimum_required(VERSION 3.10)"
   '';
 
-  nativeBuildInputs = [ cmake ];
+  # Ensure CMake runs on the build machine in cross builds.
+  nativeBuildInputs = [
+    (if stdenv.buildPlatform != stdenv.hostPlatform then buildPackages.cmake else cmake)
+  ];
 
   cmakeFlags = [
     (lib.cmakeBool "BUILD_SHARED_LIBS" true)
   ];
 
+  # Upstream installs libraries into the bindir; put them in libdir for sane consumers.
+  postInstall = ''
+    if [ -d "$out/bin" ]; then
+      mkdir -p "$out/lib"
+
+      # Unix: shared libraries
+      mv -v "$out/bin/"libnoise*.so* "$out/lib/" 2>/dev/null || true
+      mv -v "$out/bin/"libnoise*.dylib* "$out/lib/" 2>/dev/null || true
+
+      # MinGW: import libraries should live in libdir (keep DLLs in bindir)
+      mv -v "$out/bin/"*.dll.a "$out/lib/" 2>/dev/null || true
+    fi
+  '';
+
   meta = {
     description = "Portable, open-source, coherent noise-generating library for C++";
     homepage = "https://github.com/qknight/libnoise";
     license = lib.licenses.lgpl21;
     maintainers = with lib.maintainers; [ liberodark ];
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
   };
 })
