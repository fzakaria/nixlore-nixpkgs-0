From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] yubihsm-shell: 2.7.0 -> 2.7.1
Date: Thu, 12 Mar 2026 10:47:09 +0000
Message-ID: <499213.patch.896bb66b4225@nixpkgs.nixlore.dev>
In-Reply-To: <499213@nixpkgs.nixlore.dev>
References: <499213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499213/commits/896bb66b42251d6e9c6518d6596104acbcede355
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add an installCheckPhase that makes sure the HTTP connector loads.

(cherry picked from commit 0f2dbdd3282364f20420bd468551f2c443b3d849)
---
 pkgs/by-name/yu/yubihsm-shell/package.nix | 89 ++++++++++++++++-------
 1 file changed, 61 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/yu/yubihsm-shell/package.nix b/pkgs/by-name/yu/yubihsm-shell/package.nix
index 4a4731271186..3cec92b5d7b7 100644
--- a/pkgs/by-name/yu/yubihsm-shell/package.nix
+++ b/pkgs/by-name/yu/yubihsm-shell/package.nix
@@ -2,53 +2,53 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   openssl,
   libusb1,
   libedit,
+  makeWrapper,
   curl,
   gengetopt,
+  patchelf,
   pkg-config,
   pcsclite,
   help2man,
   libiconv,
+
+  # for installCheckPhase
+  versionCheckHook,
+  jq,
+  yubihsm-connector,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "yubihsm-shell";
-  version = "2.7.0";
+  version = "2.7.1";
 
   src = fetchFromGitHub {
     owner = "Yubico";
     repo = "yubihsm-shell";
-    rev = version;
-    hash = "sha256-ymGS35kjhNlFee3FEXF8n6Jm7NVaynjv+lpix6F75BQ=";
+    rev = finalAttrs.version;
+    hash = "sha256-/hmG7yVxCVTrpmm/S7oDKQQyXIEO+S5D9wMTc7oW9Io=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/Yubico/yubihsm-shell/pull/493.patch";
-      hash = "sha256-mM4ef1GV7BJT+EZ8B7+ejleTocglhxCWO/RKHZN69GE=";
-    })
-  ];
-
   postPatch = ''
-    # Can't find libyubihsm at runtime because of dlopen() in C code
-    substituteInPlace lib/yubihsm.c \
-      --replace "libyubihsm_usb.so" "$out/lib/libyubihsm_usb.so" \
-      --replace "libyubihsm_http.so" "$out/lib/libyubihsm_http.so"
     # ld: unknown option: -z
     substituteInPlace CMakeLists.txt cmake/SecurityFlags.cmake \
-      --replace "AppleClang" "Clang"
+      --replace-fail "AppleClang" "Clang"
   '';
 
-  nativeBuildInputs = [
-    pkg-config
-    cmake
-    help2man
-    gengetopt
-  ];
+  nativeBuildInputs =
+    lib.optionals stdenv.hostPlatform.isLinux [
+      patchelf
+    ]
+    ++ [
+      pkg-config
+      cmake
+      help2man
+      gengetopt
+      makeWrapper
+    ];
 
   buildInputs = [
     libusb1
@@ -63,14 +63,47 @@ stdenv.mkDerivation rec {
     libiconv
   ];
 
-  preBuild = lib.optionalString stdenv.hostPlatform.isLinux ''
-    NIX_CFLAGS_COMPILE="$(pkg-config --cflags libpcsclite) $NIX_CFLAGS_COMPILE"
-  '';
-
   # causes redefinition of _FORTIFY_SOURCE
   hardeningDisable = [ "fortify3" ];
 
+  # libyubihsm.so performs a dlopen() to connectors in $out/lib,
+  # this will solve search path issues for both the command line tools
+  # and the PKCS#11 library without patching
+  postFixup =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      patchelf --force-rpath --add-rpath "$out/lib" "$out/lib/libyubihsm.so"
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      install_name_tool -add_rpath "$out/lib" "$out/lib/libyubihsm.dylib"
+    '';
+
+  doInstallCheck = true;
+
+  __darwinAllowLocalNetworking = true;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    yubihsm-connector
+  ];
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    # yubihsm-shell should be able to connect to yubihsm-connector over http if postFixup worked
+    # note that checkPhase is more extensive and seems to require a YubiHSM plugged in,
+    # so we expect a failure here, but it should at least try to connect
+    yubihsm-connector -d </dev/null 1>&2 2>connector.log &
+    yubihsm_pid=$!
+    $out/bin/yubihsm-shell -Pv1 </dev/null || true
+    kill -INT "$yubihsm_pid" && { wait "$yubihsm_pid" || true; }
+    cat connector.log >&2
+    grep -E 'GET.+/connector/status' connector.log >/dev/null
+
+    runHook postInstallCheck
+  '';
+
   meta = {
+    mainProgram = "yubihsm-shell";
     description = "Thin wrapper around libyubihsm providing both an interactive and command-line interface to a YubiHSM";
     homepage = "https://github.com/Yubico/yubihsm-shell";
     maintainers = with lib.maintainers; [
@@ -80,4 +113,4 @@ stdenv.mkDerivation rec {
     license = lib.licenses.asl20;
     platforms = lib.platforms.all;
   };
-}
+})
