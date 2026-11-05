From: "nix-julia" <nix-julia2@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xray-rules-dat: use v2ray path for compatibility
Date: Thu, 05 Nov 2026 19:38:51 +0000
Message-ID: <583757.patch.09a83ccda0eb@nixpkgs.nixlore.dev>
In-Reply-To: <583757@nixpkgs.nixlore.dev>
References: <583757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583757/commits/09a83ccda0eb1491f71d52aeda8ffc43daabc04e
X-GitHub-Login: nix-julia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amnezia-vpn/package.nix    | 2 +-
 pkgs/by-name/xr/xray-rules-dat/package.nix | 6 +++---
 pkgs/by-name/xr/xray/package.nix           | 4 ++--
 3 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/am/amnezia-vpn/package.nix b/pkgs/by-name/am/amnezia-vpn/package.nix
index 0855cd8f657b..bb6e1b3c1736 100644
--- a/pkgs/by-name/am/amnezia-vpn/package.nix
+++ b/pkgs/by-name/am/amnezia-vpn/package.nix
@@ -152,7 +152,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Xray otherwise looks for geoip.dat and geosite.dat beside the service binary.
     substituteInPlace service/server/xray.cpp \
-      --replace-fail 'qDebug() << "Xray::startXray()";' $'qDebug() << "Xray::startXray()";\n    qputenv("XRAY_LOCATION_ASSET", QByteArrayLiteral("${xray-rules-dat}/share/xray"));'
+      --replace-fail 'qDebug() << "Xray::startXray()";' $'qDebug() << "Xray::startXray()";\n    qputenv("XRAY_LOCATION_ASSET", QByteArrayLiteral("${xray-rules-dat}/share/v2ray"));'
 
     # Link the Nix-built bindings directly instead of using a Conan package.
     substituteInPlace service/server/CMakeLists.txt \
diff --git a/pkgs/by-name/xr/xray-rules-dat/package.nix b/pkgs/by-name/xr/xray-rules-dat/package.nix
index 715833ec6195..b2363934eff3 100644
--- a/pkgs/by-name/xr/xray-rules-dat/package.nix
+++ b/pkgs/by-name/xr/xray-rules-dat/package.nix
@@ -25,9 +25,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/share/xray
-    ln -s ${finalAttrs.src}/geoip.dat $out/share/xray/geoip.dat
-    ln -s ${finalAttrs.src}/geosite.dat $out/share/xray/geosite.dat
+    mkdir -p $out/share/v2ray # Use the v2ray directory name for compatibility.
+    ln -s ${finalAttrs.src}/geoip.dat $out/share/v2ray/geoip.dat
+    ln -s ${finalAttrs.src}/geosite.dat $out/share/v2ray/geosite.dat
 
     runHook postInstall
   '';
diff --git a/pkgs/by-name/xr/xray/package.nix b/pkgs/by-name/xr/xray/package.nix
index cae2112d7a3f..898fbeefa3af 100644
--- a/pkgs/by-name/xr/xray/package.nix
+++ b/pkgs/by-name/xr/xray/package.nix
@@ -56,8 +56,8 @@ buildGo127Module (finalAttrs: {
 
   postFixup = ''
     wrapProgram $out/bin/xray \
-      --set-default V2RAY_LOCATION_ASSET $assetsDrv/share/xray \
-      --set-default XRAY_LOCATION_ASSET $assetsDrv/share/xray
+      --set-default V2RAY_LOCATION_ASSET $assetsDrv/share/v2ray \
+      --set-default XRAY_LOCATION_ASSET $assetsDrv/share/v2ray
   '';
 
   passthru = {
