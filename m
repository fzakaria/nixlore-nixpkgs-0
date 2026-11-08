From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spidermonkey_128: drop
Date: Sun, 08 Nov 2026 17:31:43 +0000
Message-ID: <585016.patch.f9d51c52e803@nixpkgs.nixlore.dev>
In-Reply-To: <585016@nixpkgs.nixlore.dev>
References: <585016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585016/commits/f9d51c52e8032837818845a49a80140b6c36347d
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

spidermonkey 128 has been end-of-life for a loooong time. we kept it
around for zeroad, but we're dropping that now, so this can go.
---
 .../interpreters/spidermonkey/128.nix         |  4 ---
 .../interpreters/spidermonkey/common.nix      | 26 +++++++------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  7 +----
 4 files changed, 11 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/development/interpreters/spidermonkey/128.nix

diff --git a/pkgs/development/interpreters/spidermonkey/128.nix b/pkgs/development/interpreters/spidermonkey/128.nix
deleted file mode 100644
index eb4054945281..000000000000
--- a/pkgs/development/interpreters/spidermonkey/128.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-import ./common.nix {
-  version = "128.14.0";
-  hash = "sha512-o88mfoK29auLZJemKxL4Wvt4/K72sSxD73lWTOgnDTMnqHM2jOSPwBjkb+9eBzOcB7mklKX/bCKoQJn5Ofap3g==";
-}
diff --git a/pkgs/development/interpreters/spidermonkey/common.nix b/pkgs/development/interpreters/spidermonkey/common.nix
index 97b72974fa37..be7cd39b66f0 100644
--- a/pkgs/development/interpreters/spidermonkey/common.nix
+++ b/pkgs/development/interpreters/spidermonkey/common.nix
@@ -8,7 +8,6 @@
   fetchpatch,
 
   # build time
-  apple-sdk_14,
   apple-sdk_15,
   buildPackages,
   cargo,
@@ -23,7 +22,6 @@
   zip,
 
   # runtime
-  icu75,
   icu77,
   nspr,
   readline,
@@ -32,7 +30,7 @@
 }:
 
 let
-  apple-sdk = (if (lib.versionAtLeast version "140") then apple-sdk_15 else apple-sdk_14);
+  apple-sdk = apple-sdk_15;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "spidermonkey";
@@ -52,12 +50,6 @@ stdenv.mkDerivation (finalAttrs: {
     # use pkg-config for all systems
     ./always-check-for-pkg-config-128.patch
     ./allow-system-s-nspr-and-icu-on-bootstrapped-sysroot-128.patch
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.system == "i686-linux") [
-    # Fixes i686 build, https://bugzilla.mozilla.org/show_bug.cgi?id=1729459
-    ./fix-float-i686.patch
-  ]
-  ++ lib.optionals (lib.versionAtLeast version "140") [
     # mozjs-140.pc does not contain -DXP_UNIX on Linux
     # https://bugzilla.mozilla.org/show_bug.cgi?id=1973994
     (fetchpatch {
@@ -65,7 +57,11 @@ stdenv.mkDerivation (finalAttrs: {
       hash = "sha256-SsyO5g7wlrxE7y2+VTHfmUDamofeZVqge8fv2y0ZhuU=";
     })
   ]
-  ++ lib.optionals (lib.versionAtLeast version "140" && stdenv.hostPlatform.is32bit) [
+  ++ lib.optionals (stdenv.hostPlatform.system == "i686-linux") [
+    # Fixes i686 build, https://bugzilla.mozilla.org/show_bug.cgi?id=1729459
+    ./fix-float-i686.patch
+  ]
+  ++ lib.optionals stdenv.hostPlatform.is32bit [
     ./fix-32bit-build.patch
   ];
 
@@ -84,7 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    (if (lib.versionAtLeast version "140") then icu77 else icu75)
+    icu77
     nspr
     readline
     zlib
@@ -113,8 +109,6 @@ stdenv.mkDerivation (finalAttrs: {
     "--enable-release"
     "--enable-shared-js"
     "--disable-debug"
-  ]
-  ++ lib.optionals (lib.versionAtLeast version "140") [
     # For pkgconfig file.
     # https://bugzilla.mozilla.org/show_bug.cgi?id=1907030
     # https://bugzilla.mozilla.org/show_bug.cgi?id=1957023
@@ -162,10 +156,8 @@ stdenv.mkDerivation (finalAttrs: {
       configureScript=../js/src/configure
     '';
 
-  env = lib.optionalAttrs (lib.versionAtLeast version "140") {
-    # '-Wformat-security' ignored without '-Wformat'
-    NIX_CFLAGS_COMPILE = "-Wformat";
-  };
+  # '-Wformat-security' ignored without '-Wformat'
+  env.NIX_CFLAGS_COMPILE = "-Wformat";
 
   # Remove unnecessary static lib
   preFixup = ''
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 0840da7f6efa..86f6e00743ef 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2563,6 +2563,7 @@ mapAliases {
   speed_dreams = speed-dreams; # Added 2026-01-19
   spidermonkey_91 = throw "'spidermonkey_91 is EOL since 2022/09"; # Added 2025-08-26
   spidermonkey_115 = throw "'spidermonkey_115 is EOL since 2024/09"; # Added 2026-07-06
+  spidermonkey_128 = throw "'spidermonkey_128 has been removed, as it is end-of-life since since September 2025"; # Added 2026-11-08
   splayer = warnAlias "'splayer' has been replaced by 'splayer-next'" splayer-next; # Added 2026-08-12
   spoof = throw "'spoof' has been removed, as it is broken with the latest MacOS versions and is unmaintained upstream"; # Added 2025-11-14
   spotify-unwrapped = throw "'spotify-unwrapped' has been renamed to/replaced by 'spotify'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 004ebed33d9d..181b69d75e3d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4414,12 +4414,7 @@ with pkgs;
   spark4 = spark_4_0;
   spark = spark_4_0;
 
-  inherit
-    ({
-      spidermonkey_128 = callPackage ../development/interpreters/spidermonkey/128.nix { };
-      spidermonkey_140 = callPackage ../development/interpreters/spidermonkey/140.nix { };
-    })
-    spidermonkey_128
+  inherit ({ spidermonkey_140 = callPackage ../development/interpreters/spidermonkey/140.nix { }; })
     spidermonkey_140
     ;
 
