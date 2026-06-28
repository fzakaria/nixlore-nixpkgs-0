From: "proitheus" <me@mail.proitheus.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clash-verge-rev: add darwin support
Date: Sun, 28 Jun 2026 00:27:14 +0000
Message-ID: <536157.patch.8ebcf03b3b49@nixpkgs.nixlore.dev>
In-Reply-To: <536157@nixpkgs.nixlore.dev>
References: <536157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536157/commits/8ebcf03b3b49a2beae9ce3bad59fe8c432c5b00c
X-GitHub-Login: proItheus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: opencode (deepseek deepseek-v4-pro)
---
 pkgs/by-name/cl/clash-verge-rev/package.nix   | 23 +++++++++-
 pkgs/by-name/cl/clash-verge-rev/service.nix   |  9 ++--
 pkgs/by-name/cl/clash-verge-rev/unwrapped.nix | 42 ++++++++++++-------
 3 files changed, 53 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/cl/clash-verge-rev/package.nix b/pkgs/by-name/cl/clash-verge-rev/package.nix
index b09d09b28d4b..3ba86ab68d1d 100644
--- a/pkgs/by-name/cl/clash-verge-rev/package.nix
+++ b/pkgs/by-name/cl/clash-verge-rev/package.nix
@@ -55,7 +55,7 @@ let
     maintainers = with lib.maintainers; [
       hhr2020
     ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 in
 stdenv.mkDerivation {
@@ -67,12 +67,15 @@ stdenv.mkDerivation {
     ;
 
   nativeBuildInputs = [
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     wrapGAppsHook3
   ];
 
   installPhase = ''
     runHook preInstall
-
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
     mkdir -p $out/{bin,share,lib/Clash\ Verge/resources}
     cp -r ${unwrapped}/share/* $out/share
     cp -r ${unwrapped}/bin/clash-verge $out/bin/clash-verge
@@ -83,7 +86,23 @@ stdenv.mkDerivation {
     ln -s ${v2ray-geoip}/share/v2ray/geoip.dat $out/lib/Clash\ Verge/resources/geoip.dat
     ln -s ${v2ray-domain-list-community}/share/v2ray/geosite.dat $out/lib/Clash\ Verge/resources/geosite.dat
     ln -s ${dbip-country-lite.mmdb} $out/lib/Clash\ Verge/resources/Country.mmdb
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/{Applications,bin}
+    cp -R ${unwrapped}/Applications/Clash\ Verge.app $out/Applications/
+    chmod -R u+w $out/Applications/Clash\ Verge.app
+
+    ln -s ${mihomo}/bin/mihomo $out/Applications/Clash\ Verge.app/Contents/MacOS/verge-mihomo
+
+    mkdir -p $out/Applications/Clash\ Verge.app/Contents/Resources/resources
+    ln -s ${v2ray-geoip}/share/v2ray/geoip.dat $out/Applications/Clash\ Verge.app/Contents/Resources/resources/geoip.dat
+    ln -s ${v2ray-domain-list-community}/share/v2ray/geosite.dat $out/Applications/Clash\ Verge.app/Contents/Resources/resources/geosite.dat
+    ln -s ${dbip-country-lite.mmdb} $out/Applications/Clash\ Verge.app/Contents/Resources/resources/Country.mmdb
+    cp ${service}/bin/clash-verge-service $out/Applications/Clash\ Verge.app/Contents/Resources/resources/clash-verge-service
 
+    ln -s "$out/Applications/Clash Verge.app/Contents/MacOS/clash-verge" "$out/bin/clash-verge"
+  ''
+  + ''
     runHook postInstall
   '';
   # For testing convenience
diff --git a/pkgs/by-name/cl/clash-verge-rev/service.nix b/pkgs/by-name/cl/clash-verge-rev/service.nix
index 49dad0962642..c1b70268180e 100644
--- a/pkgs/by-name/cl/clash-verge-rev/service.nix
+++ b/pkgs/by-name/cl/clash-verge-rev/service.nix
@@ -1,4 +1,6 @@
 {
+  lib,
+  stdenv,
   rustPlatform,
   fetchFromGitHub,
   meta,
@@ -31,17 +33,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "standalone"
   ];
 
-  nativeCheckInputs = [
+  nativeCheckInputs = lib.optionals stdenv.hostPlatform.isLinux [
     procps
   ];
   # build test helper binaries for tests
-  preCheck = ''
+  preCheck = lib.optionalString stdenv.hostPlatform.isLinux ''
     cargo build --features=standalone,test
   '';
-  checkFeatures = [
+  checkFeatures = lib.optionals stdenv.hostPlatform.isLinux [
     "standalone"
     "test"
     "client"
   ];
+  doCheck = stdenv.hostPlatform.isLinux;
   inherit meta;
 })
diff --git a/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix b/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
index 7acef8fcb848..274434c54a3a 100644
--- a/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
+++ b/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
@@ -1,4 +1,6 @@
 {
+  lib,
+  stdenv,
   pname,
   version,
   src,
@@ -16,11 +18,11 @@
   pnpm_9,
   fetchPnpmDeps,
   pnpmConfigHook,
+  wrapGAppsHook3,
 
   glib,
   kdePackages,
   libayatana-appindicator,
-  libsForQt5,
   libsoup_3,
   openssl,
   webkitgtk_4_1,
@@ -59,14 +61,6 @@ rustPlatform.buildRustPackage {
       --replace-fail 'once("/tmp")' 'once(&std::env::var("XDG_RUNTIME_DIR").unwrap_or_else(|_| std::env::var("UID").map(|uid| format!("/run/user/{}", uid)).unwrap_or_else(|_| "/tmp".to_string())))' \
       --replace-fail 'join("verge")' 'join("clash-verge-rev")'
 
-    substituteInPlace $cargoDepsCopy/*/libappindicator-sys-*/src/lib.rs \
-      --replace-fail "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
-
-    substituteInPlace $cargoDepsCopy/*/sysproxy-*/src/linux.rs \
-      --replace-fail '"gsettings"' '"${glib.bin}/bin/gsettings"' \
-      --replace-fail '"kreadconfig6"' '"${kdePackages.kconfig}/bin/kreadconfig6"' \
-      --replace-fail '"kwriteconfig6"' '"${kdePackages.kconfig}/bin/kwriteconfig6"'
-
     # this file tries to override the linker used when compiling for certain platforms
     rm .cargo/config.toml
 
@@ -76,6 +70,15 @@ rustPlatform.buildRustPackage {
       del(.bundle.resources) |
       del(.bundle.externalBin)
     ' src-tauri/tauri.conf.json | sponge src-tauri/tauri.conf.json
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    substituteInPlace $cargoDepsCopy/*/libappindicator-sys-*/src/lib.rs \
+      --replace-fail "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
+
+    substituteInPlace $cargoDepsCopy/*/sysproxy-*/src/linux.rs \
+      --replace-fail '"gsettings"' '"${glib.bin}/bin/gsettings"' \
+      --replace-fail '"kreadconfig6"' '"${kdePackages.kconfig}/bin/kreadconfig6"' \
+      --replace-fail '"kwriteconfig6"' '"${kdePackages.kconfig}/bin/kwriteconfig6"'
 
     jq 'del(.bundle.externalBin)' src-tauri/tauri.linux.conf.json | sponge src-tauri/tauri.linux.conf.json
   '';
@@ -85,21 +88,28 @@ rustPlatform.buildRustPackage {
     jq
     moreutils
     nodejs
-    pkg-config
     pnpmConfigHook
     pnpm_9
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    pkg-config
+    wrapGAppsHook3
   ];
 
   buildInputs = [
+    openssl
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     libayatana-appindicator
     libsoup_3
-    openssl
     webkitgtk_4_1
   ];
 
-  # make sure the .desktop file name does not contain whitespace,
-  # so that the service can register it as an auto-start item
-  postInstall = ''
-    mv $out/share/applications/Clash\ Verge.desktop $out/share/applications/clash-verge.desktop
-  '';
+  postInstall =
+    ""
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      # make sure the .desktop file name does not contain whitespace,
+      # so that the service can register it as an auto-start item
+      mv $out/share/applications/Clash\ Verge.desktop $out/share/applications/clash-verge.desktop
+    '';
 }
