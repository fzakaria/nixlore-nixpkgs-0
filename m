From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] uasm: fix build on windows
Date: Tue, 10 Feb 2026 20:42:10 +0000
Message-ID: <489204.patch.8145946a93f4@nixpkgs.nixlore.dev>
In-Reply-To: <489204@nixpkgs.nixlore.dev>
References: <489204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489204/commits/8145946a93f4b4d6e2dea1c6acd59c518e67241e
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ua/uasm/package.nix | 52 ++++++++++++++++++++++++++------
 1 file changed, 43 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ua/uasm/package.nix b/pkgs/by-name/ua/uasm/package.nix
index dc05c0b564d8..00fd015ef578 100644
--- a/pkgs/by-name/ua/uasm/package.nix
+++ b/pkgs/by-name/ua/uasm/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "Terraspace";
-    repo = "uasm";
+    repo = "UASM";
     tag = "v${finalAttrs.version}r";
     hash = "sha256-HaiK2ogE71zwgfhWL7fesMrNZYnh8TV/kE3ZIS0l85w=";
   };
@@ -20,22 +20,53 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   makefile =
-    if stdenv.hostPlatform.isDarwin then "Makefile-OSX-Clang-64.mak" else "Makefile-Linux-GCC-64.mak";
-
-  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
+    if stdenv.hostPlatform.isDarwin then
+      "Makefile-OSX-Clang-64.mak"
+    else if stdenv.hostPlatform.isWindows then
+      "Makefile-DOS-GCC.mak"
+    else
+      "Makefile-Linux-GCC-64.mak";
 
   # Needed for compiling with GCC > 13
-  env.CFLAGS = "-std=c99 -Wno-incompatible-pointer-types -Wno-implicit-function-declaration -Wno-int-conversion";
+  env.NIX_CFLAGS_COMPILE = lib.escapeShellArgs [
+    "-std=c99"
+    "-Wno-incompatible-pointer-types"
+    "-Wno-int-conversion"
+    "-Wno-implicit-function-declaration"
+  ];
 
   installPhase = ''
     runHook preInstall
 
-    install -Dt "$out/bin" -m0755 GccUnixR/uasm
-    install -Dt "$out/share/doc/uasm" -m0644 {Readme,History}.txt Doc/*
+    ${
+      if stdenv.hostPlatform.isWindows then
+        ''
+          install -Dm0755 DJGPPr/hjwasm.exe "$out/bin/hjwasm.exe"
+          install -Dm0755 DJGPPr/hjwasm.exe "$out/bin/uasm.exe"
+        ''
+      else
+        ''
+          install -Dt "$out/bin" -m0755 GccUnixR/uasm
+        ''
+    }
+    install -Dt "$out/share/doc/${finalAttrs.pname}" -m0644 {Readme,History}.txt Doc/*
 
     runHook postInstall
   '';
 
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  postPatch = ''
+    substituteInPlace Makefile-DOS-GCC.mak \
+      --replace-fail "gcc.exe" "${stdenv.cc.targetPrefix}cc"
+
+    substituteInPlace Makefile-Linux-GCC-64.mak \
+      --replace-fail "CC = gcc" "CC=${stdenv.cc.targetPrefix}cc"
+  '';
+
   passthru.tests.version = testers.testVersion {
     package = uasm;
     command = "uasm -h";
@@ -46,8 +77,11 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.terraspace.co.uk/uasm.html";
     description = "Free MASM-compatible assembler based on JWasm";
     mainProgram = "uasm";
-    platforms = lib.platforms.unix;
-    maintainers = [ lib.maintainers.zane ];
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+    maintainers = with lib.maintainers; [
+      zane
+      ccicnce113424
+    ];
     license = lib.licenses.watcom;
     broken = stdenv.hostPlatform.isDarwin;
   };
