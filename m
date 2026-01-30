From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] transmission_4: 4.0.6 -> 4.1.0
Date: Fri, 30 Jan 2026 13:10:28 +0000
Message-ID: <485318.patch.db7b3afe4f88@nixpkgs.nixlore.dev>
In-Reply-To: <485318@nixpkgs.nixlore.dev>
References: <485318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485318/commits/db7b3afe4f8856bf06adde658d330b1dffd4f865
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/p2p/transmission/4.nix         | 154 +++++++++++++-----
 1 file changed, 116 insertions(+), 38 deletions(-)

diff --git a/pkgs/applications/networking/p2p/transmission/4.nix b/pkgs/applications/networking/p2p/transmission/4.nix
index 95650f52160f..474b604bacbe 100644
--- a/pkgs/applications/networking/p2p/transmission/4.nix
+++ b/pkgs/applications/networking/p2p/transmission/4.nix
@@ -2,12 +2,14 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  fetchpatch2,
+  fetchpatch,
   cmake,
   pkg-config,
   python3,
   openssl,
+  crc32c,
   curl,
+  gtest,
   libevent,
   inotify-tools,
   systemd,
@@ -16,13 +18,16 @@
   libb64,
   libutp,
   libdeflate,
+  rapidjson,
+  small,
   utf8cpp,
   fmt,
   libpsl,
   miniupnpc,
   dht,
   libnatpmp,
-  libiconv,
+  nix-update-script,
+  wide-integer,
   # Build options
   enableGTK3 ? false,
   gtkmm3,
@@ -41,7 +46,7 @@
 }:
 
 let
-  inherit (lib) cmakeBool optionals;
+  inherit (lib) cmakeBool cmakeFeature optionals;
 
   apparmorRules = apparmorRulesFromClosure { name = "transmission-daemon"; } (
     [
@@ -62,26 +67,109 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "transmission";
-  version = "4.0.6";
+  version = "4.1.0";
 
   src = fetchFromGitHub {
     owner = "transmission";
     repo = "transmission";
     rev = finalAttrs.version;
-    hash = "sha256-KBXvBFgrJ3njIoXrxHbHHLsiocwfd7Eba/GNI8uZA38=";
+    hash = "sha256-glmwa06+jCyL9G2Rc58Yrvzo+/6Qu3bqwqy02RWgG64=";
     fetchSubmodules = true;
   };
 
   patches = [
-    (fetchpatch2 {
-      url = "https://github.com/transmission/transmission/commit/febfe49ca3ecab1a7142ecb34012c1f0b2bcdee8.patch?full_index=1";
-      hash = "sha256-Ge0+AXf/ilfMieGBAdvvImY7JOb0gGIdeKprC37AROs=";
+    # build: add `USE_SYSTEM_DEFAULT` option
+    (fetchpatch {
+      url = "https://github.com/transmission/transmission/commit/6327cc6c2e55e8885841c0094dc7d1a5cdd54b11.patch?full_index=1";
+      hash = "sha256-Q0MUA7/7mvITX9es0NdyCdReRTUF0FM6FM6xMi1CDdY=";
       excludes = [
-        # The submodule that we don't use (we use our miniupnp)
-        "third-party/miniupnp"
-        # Hunk fails for this one, but we don't care because we don't rely upon
-        # xcode definitions even for the Darwin build.
-        "Transmission.xcodeproj/project.pbxproj"
+        ".github/*"
+      ];
+    })
+    # build: infrastructure for third party submodules
+    (fetchpatch {
+      url = "https://github.com/transmission/transmission/commit/16ec031a280b6a39e3f0b202d5e490260068eae1.patch?full_index=1";
+      hash = "sha256-/2N53zwsZBD7IzbiDRcTXpW2A7g/szzN4YSrTRGrjck=";
+    })
+    # build: improve building with system libb64
+    (fetchpatch {
+      url = "https://github.com/transmission/transmission/commit/9cee1d3d3b7564b8f5983f515b6d97b529fd1d27.patch?full_index=1";
+      hash = "sha256-/5nR3OmK4ItjyV0mHngdmaeXVIZ+QBYLvA9w282b9yI=";
+    })
+    # build: support building with system {fmt}
+    (fetchpatch {
+      url = "https://github.com/transmission/transmission/commit/665f689e44e909b05ceeed4a268823cdbb14465c.patch?full_index=1";
+      hash = "sha256-E1sqwXxWkxw6ii+S3kk9AE33ZspKua108v/FzqnNXCI=";
+      excludes = [
+        ".github/*"
+      ];
+    })
+    # build: improve building with system libdeflate
+    (fetchpatch {
+      url = "https://github.com/transmission/transmission/commit/b617dea8ada34ec3a34884debc850742126c5d49.patch?full_index=1";
+      hash = "sha256-xfHI5EvK/oWip+PjbfaaJ5/7/V0RTHeHwHxYj5EMAAk=";
+    })
+    # build: improve building with system libnatpmp
+    (fetchpatch {
+      url = "https://github.com/transmission/transmission/commit/0845c44c1488461ebf1622fbfbce57a64b28d023.patch?full_index=1";
+      hash = "sha256-XC4aT0eGMQ80y5vTfpJG51i/mkeZOGPq1lJGe1T9mG4=";
+    })
+    # build: improve building with system psl
+    (fetchpatch {
+      url = "https://github.com/transmission/transmission/commit/4a900b10e735432442e21df2610cabcd0d8eb076.patch?full_index=1";
+      hash = "sha256-WhhsgBIqwgNeF0BKA/VZh2d7JpySVvrB9/GtCot2S4E=";
+    })
+    # build: improve building with system dht
+    (fetchpatch {
+      url = "https://github.com/transmission/transmission/commit/daf15c01c3692248051de8a5b34e899847454c47.patch?full_index=1";
+      hash = "sha256-jx126uhNgm86qkis8rXVKcCz1k/efOLg1zTsLq9KQg4=";
+    })
+    # build: improve building with system crc32c
+    (fetchpatch {
+      url = "https://github.com/transmission/transmission/commit/d9585782a60bf760468c5bf5aea6ff8c9aabc7b2.patch?full_index=1";
+      hash = "sha256-zYmOQKf+KEfdZ+lWMTY8N7DcDcIxaG/jMuWQ5P9rrVA=";
+    })
+    # build: support building with system small
+    (fetchpatch {
+      url = "https://github.com/transmission/transmission/commit/bcac3bd461055276d487f11df3dc994a5bf34cf9.patch?full_index=1";
+      hash = "sha256-G8FobjaEJxMYCW+eTCLVq5KJRIiZOp3JJr4t5tpNqBE=";
+      excludes = [
+        ".github/*"
+      ];
+    })
+    # build: support building with system wide-integer
+    (fetchpatch {
+      url = "https://github.com/transmission/transmission/commit/c738b9fe4d2aac0ca2b0697b88eeb72c12494bb2.patch?full_index=1";
+      hash = "sha256-soGz0bSyqwQp9qE+Bf2FAKWNXp0vqXdFW5iJPs4g40o=";
+      excludes = [
+        ".github/*"
+      ];
+    })
+    # build: support building with system utf8cpp
+    (fetchpatch {
+      url = "https://github.com/transmission/transmission/commit/e687db8f26a0693a645206bb0656d4451aa49a91.patch?full_index=1";
+      hash = "sha256-+b8txQxP17e/J/T2ZKVYgWws/hAwYlk66w/9yNcuwxs=";
+      excludes = [
+        ".github/*"
+      ];
+    })
+    # build: improve building with system libutp
+    (fetchpatch {
+      url = "https://github.com/transmission/transmission/commit/357004529c0acd7235197c0d51979f8699b54b37.patch?full_index=1";
+      hash = "sha256-OVa4nxKZUjluakiqmFbOqNyptyVD2YA43L4ObMiqVO4=";
+    })
+    # build: improve building with system miniupnpc
+    (fetchpatch {
+      url = "https://github.com/transmission/transmission/commit/63226411dbb7cec145da7d2cda44fae4f4ae6d3b.patch?full_index=1";
+      hash = "sha256-sXQgUh457XN8POPJ2YPVkrpGVOBUypNhrEfx9T7iKeM=";
+    })
+    # build: support building with system gtest
+    (fetchpatch {
+      url = "https://github.com/transmission/transmission/commit/02ca4e3e2b219c1552f48eb67eac5dd1a277dce2.patch?full_index=1";
+      hash = "sha256-9ta2D77h0huM0qwNDqjZ3Tv1n9uTQsHgQwjyR9rpvmk=";
+      excludes = [
+        ".github/*"
+        "tests/libtransmission/utils-apple-test.mm"
       ];
     })
   ];
@@ -98,33 +186,16 @@ stdenv.mkDerivation (finalAttrs: {
     (cmakeBool "ENABLE_MAC" false) # requires xcodebuild
     (cmakeBool "ENABLE_QT" (enableQt5 || enableQt6))
     (cmakeBool "INSTALL_LIB" installLib)
+    (cmakeFeature "RUN_CLANG_TIDY" "OFF")
+    (cmakeFeature "USE_SYSTEM_DEFAULT" "ON")
+    (cmakeFeature "USE_SYSTEM_GTEST" "ON")
+    (cmakeFeature "WideInteger_DIR" "${wide-integer}/lib/cmake/wide-integer/")
   ]
   ++ optionals stdenv.hostPlatform.isDarwin [
     # Transmission sets this to 10.13 if not explicitly specified, see https://github.com/transmission/transmission/blob/0be7091eb12f4eb55f6690f313ef70a66795ee72/CMakeLists.txt#L7-L16.
     "-DCMAKE_OSX_DEPLOYMENT_TARGET=${stdenv.hostPlatform.darwinMinVersion}"
   ];
 
-  postPatch = ''
-    # Clean third-party libraries to ensure system ones are used.
-    # Excluding gtest since it is hardcoded to vendored version. The rest of the listed libraries are not packaged.
-    pushd third-party
-    for f in *; do
-        if [[ ! $f =~ googletest|wildmat|fast_float|wide-integer|jsonsl ]]; then
-            rm -r "$f"
-        fi
-    done
-    popd
-    rm \
-      cmake/FindFmt.cmake \
-      cmake/FindUtfCpp.cmake
-    # Upstream uses different config file name.
-    substituteInPlace CMakeLists.txt --replace 'find_package(UtfCpp)' 'find_package(utf8cpp)'
-
-    # Use gettext even on Darwin
-    substituteInPlace libtransmission/utils.h \
-      --replace-fail '#if defined(HAVE_GETTEXT) && !defined(__APPLE__)' '#if defined(HAVE_GETTEXT)'
-  '';
-
   nativeBuildInputs = [
     pkg-config
     cmake
@@ -135,9 +206,11 @@ stdenv.mkDerivation (finalAttrs: {
   ++ optionals enableQt6 [ qt6Packages.wrapQtAppsHook ];
 
   buildInputs = [
+    crc32c
     curl
     dht
     fmt
+    gtest
     libb64
     libdeflate
     libevent
@@ -147,7 +220,10 @@ stdenv.mkDerivation (finalAttrs: {
     miniupnpc
     openssl
     pcre
+    rapidjson
+    small
     utf8cpp
+    wide-integer
     zlib
   ]
   ++ optionals enableQt5 (
@@ -193,12 +269,14 @@ stdenv.mkDerivation (finalAttrs: {
       include if exists <local/bin.transmission-daemon>
     }
     EOF
-    install -Dm0444 -t $out/share/icons ../qt/icons/transmission.svg
   '';
 
-  passthru.tests = {
-    apparmor = nixosTests.transmission_4; # starts the service with apparmor enabled
-    smoke-test = nixosTests.bittorrent;
+  passthru = {
+    tests = {
+      apparmor = nixosTests.transmission_4; # starts the service with apparmor enabled
+      smoke-test = nixosTests.bittorrent;
+    };
+    updateScript = nix-update-script { };
   };
 
   meta = {
