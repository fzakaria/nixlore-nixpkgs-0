From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yubihsm-shell: 2.7.0 -> 2.7.1
Date: Sun, 01 Feb 2026 05:40:57 +0000
Message-ID: <485849.patch.0f2dbdd32823@nixpkgs.nixlore.dev>
In-Reply-To: <485849@nixpkgs.nixlore.dev>
References: <485849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485849/commits/0f2dbdd3282364f20420bd468551f2c443b3d849
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add an installCheckPhase that makes sure the HTTP connector loads.
---
 pkgs/by-name/yu/yubihsm-shell/package.nix | 83 ++++++++++++++++-------
 1 file changed, 58 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/yu/yubihsm-shell/package.nix b/pkgs/by-name/yu/yubihsm-shell/package.nix
index cbc4571fe2f3..3cec92b5d7b7 100644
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
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "yubihsm-shell";
-  version = "2.7.0";
+  version = "2.7.1";
 
   src = fetchFromGitHub {
     owner = "Yubico";
     repo = "yubihsm-shell";
     rev = finalAttrs.version;
-    hash = "sha256-ymGS35kjhNlFee3FEXF8n6Jm7NVaynjv+lpix6F75BQ=";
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
@@ -63,14 +63,47 @@ stdenv.mkDerivation (finalAttrs: {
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
