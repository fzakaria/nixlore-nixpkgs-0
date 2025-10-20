From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clash-verge-rev: add darwin support
Date: Mon, 20 Oct 2025 14:03:45 +0000
Message-ID: <453876.patch.dfb7ad0535f5@nixpkgs.nixlore.dev>
In-Reply-To: <453876@nixpkgs.nixlore.dev>
References: <453876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453876/commits/dfb7ad0535f5f6e38d8a995379224c8a97ae325e
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clash-verge-rev/package.nix   | 23 +++++++++++++++----
 pkgs/by-name/cl/clash-verge-rev/unwrapped.nix | 19 +++++++++++----
 2 files changed, 33 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/cl/clash-verge-rev/package.nix b/pkgs/by-name/cl/clash-verge-rev/package.nix
index 28d6cb31b733..6e531f1755f1 100644
--- a/pkgs/by-name/cl/clash-verge-rev/package.nix
+++ b/pkgs/by-name/cl/clash-verge-rev/package.nix
@@ -66,7 +66,7 @@ let
     maintainers = with lib.maintainers; [
       hhr2020
     ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
   };
 in
 stdenv.mkDerivation {
@@ -83,17 +83,30 @@ stdenv.mkDerivation {
 
   installPhase = ''
     runHook preInstall
-
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
     mkdir -p $out/{bin,share,lib/Clash\ Verge/resources}
     cp -r ${unwrapped}/share/* $out/share
     cp -r ${unwrapped}/bin/clash-verge $out/bin/clash-verge
     # This can't be symbol linked. It will find mihomo in its runtime path
     cp ${service}/bin/clash-verge-service $out/bin/clash-verge-service
     ln -s ${mihomo}/bin/mihomo $out/bin/verge-mihomo
+    export resourceDir="$out/lib/Clash Verge/resources"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p "$out/Applications"
+    cp -r "${unwrapped}/Applications/Clash Verge.app" "$out/Applications/Clash Verge.app"
+    chmod -R u+w "$out/Applications/Clash Verge.app"
+    mkdir -p "$out/Applications/Clash Verge.app/Contents/Resources/resources"
+    cp ${service}/bin/clash-verge-service "$out/Applications/Clash Verge.app/Contents/Resources/resources/clash-verge-service"
+    ln -s ${mihomo}/bin/mihomo "$out/Applications/Clash Verge.app/Contents/MacOS/verge-mihomo"
+    export resourceDir="$out/Applications/Clash Verge.app/Contents/Resources/resources"
+  ''
+  + ''
     # people who want to use alpha build show override mihomo themselves. The alpha core entry was removed in clash-verge.
-    ln -s ${v2ray-geoip}/share/v2ray/geoip.dat $out/lib/Clash\ Verge/resources/geoip.dat
-    ln -s ${v2ray-domain-list-community}/share/v2ray/geosite.dat $out/lib/Clash\ Verge/resources/geosite.dat
-    ln -s ${dbip-country-lite.mmdb} $out/lib/Clash\ Verge/resources/Country.mmdb
+    ln -s ${v2ray-geoip}/share/v2ray/geoip.dat "$resourceDir/geoip.dat"
+    ln -s ${v2ray-domain-list-community}/share/v2ray/geosite.dat "$resourceDir/geosite.dat"
+    ln -s ${dbip-country-lite.mmdb} "$resourceDir/Country.mmdb"
 
     runHook postInstall
   '';
diff --git a/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix b/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
index 58b985d92210..1aec947d73ab 100644
--- a/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
+++ b/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
@@ -4,6 +4,9 @@
   src,
   meta,
 
+  lib,
+  stdenv,
+
   pnpm-hash,
   vendor-hash,
 
@@ -23,6 +26,7 @@
   libsoup,
   openssl,
   webkitgtk_4_1,
+  curl,
 }:
 
 rustPlatform.buildRustPackage {
@@ -48,7 +52,8 @@ rustPlatform.buildRustPackage {
     # We disable the option to try to use the bleeding-edge version of mihomo
     # If you need a newer version, you can override the mihomo input of the wrapped package
     sed -i -e '/Mihomo Alpha/d' ./src/components/setting/mods/clash-core-viewer.tsx
-
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
     # See service.nix for reasons
     substituteInPlace src-tauri/src/core/service_ipc.rs \
       --replace-fail "/tmp/clash-verge-service.sock" "/run/clash-verge-rev/service.sock"
@@ -68,7 +73,8 @@ rustPlatform.buildRustPackage {
       --replace-fail '"kreadconfig6"' '"${kdePackages.kconfig}/bin/kreadconfig6"' \
       --replace-fail '"kwriteconfig5"' '"${libsForQt5.kconfig}/bin/kwriteconfig5"' \
       --replace-fail '"kwriteconfig6"' '"${kdePackages.kconfig}/bin/kwriteconfig6"'
-
+  ''
+  + ''
     # this file tries to override the linker used when compiling for certain platforms
     rm .cargo/config.toml
 
@@ -98,15 +104,20 @@ rustPlatform.buildRustPackage {
   ];
 
   buildInputs = [
-    libayatana-appindicator
     libsoup
     openssl
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libayatana-appindicator
     webkitgtk_4_1
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    curl
   ];
 
   # make sure the .desktop file name does not contain whitespace,
   # so that the service can register it as an auto-start item
-  postInstall = ''
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
     mv $out/share/applications/Clash\ Verge.desktop $out/share/applications/clash-verge.desktop
   '';
 }
