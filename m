From: "sund3RRR" <evenquantity@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amnezia-vpn: 4.8.11.4 -> 4.8.14.1
Date: Sat, 07 Feb 2026 19:30:31 +0000
Message-ID: <488067.patch.d2fc66312102@nixpkgs.nixlore.dev>
In-Reply-To: <488067@nixpkgs.nixlore.dev>
References: <488067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488067/commits/d2fc6631210277dbefad39a2bf2e1d875a3c9c7d
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amnezia-vpn/package.nix  | 83 ++++++++----------------
 pkgs/by-name/am/amnezia-vpn/xray-lib.nix | 38 +++++++++++
 2 files changed, 66 insertions(+), 55 deletions(-)
 create mode 100644 pkgs/by-name/am/amnezia-vpn/xray-lib.nix

diff --git a/pkgs/by-name/am/amnezia-vpn/package.nix b/pkgs/by-name/am/amnezia-vpn/package.nix
index 1adc4f6dca7d..4dd29a00faa8 100644
--- a/pkgs/by-name/am/amnezia-vpn/package.nix
+++ b/pkgs/by-name/am/amnezia-vpn/package.nix
@@ -21,55 +21,42 @@
   xray,
   nix-update-script,
   bash,
+  callPackage,
 }:
 let
-  awg-vendored = amneziawg-go.overrideAttrs (
+  amneziawg' = amneziawg-go.overrideAttrs (
     finalAttrs: prevAttrs: {
       name = "amneziawg-go";
-      version = "0.2.13";
+      version = "0.2.16";
 
       src = fetchFromGitHub {
         owner = "amnezia-vpn";
         repo = "amneziawg-go";
         tag = "v${finalAttrs.version}";
-        hash = "sha256-vXSPUGBMP37kXJ4Zn5TDLAzG8N+yO/IIj9nSKrZ+sFA=";
+        hash = "sha256-JGmWMPVgereSZmdHUHC7ZqWCwUNfxfj3xBf/XDDHhpo=";
       };
 
-      vendorHash = "sha256-9OtIb3UQXpAA0OzPhDIdb9lXZQHHiYCcmjHAU+vCtpk=";
+      vendorHash = "sha256-ZO8sLOaEY3bii9RSxzXDTCcwlsQEYmZDI+X1WPXbE9c=";
     }
   );
 
-  amnezia-tun2socks = tun2socks.overrideAttrs (
+  tun2socks' = tun2socks.overrideAttrs (
     finalAttrs: prevAttrs: {
-      pname = "amnezia-tun2socks";
-      version = "2.5.4";
+      pname = "tun2socks";
+      version = "2.5.2-c8f8cb5";
 
       src = fetchFromGitHub {
-        owner = "amnezia-vpn";
-        repo = "amnezia-tun2socks";
-        tag = "v${finalAttrs.version}";
-        hash = "sha256-lHo7WtcqccBSHly6neuksh1gC7RCKxbFNX9KSKNNeK8=";
+        owner = "xjasonlyu";
+        repo = "tun2socks";
+        rev = "c8f8cb5caf6796039a08d3ebad5354767795628b";
+        hash = "sha256-VF8Mm323w0dwhXyFAJVi67BWepury59sVq1+DDzBjU8=";
       };
 
-      vendorHash = "sha256-VvOaTJ6dBFlbGZGxnHy2sCtds1tyhu6VsPewYpsDBiM=";
+      vendorHash = "sha256-fHwr/Hnqufgi3D93GLxd5lqNetJswWvQ0+MqPq3QxV4=";
     }
   );
 
-  amnezia-xray = xray.overrideAttrs (
-    finalAttrs: prevAttrs: {
-      pname = "amnezia-xray";
-      version = "1.8.15";
-
-      src = fetchFromGitHub {
-        owner = "amnezia-vpn";
-        repo = "amnezia-xray-core";
-        tag = "v${finalAttrs.version}";
-        hash = "sha256-3ZGkfGxYl9/yE7Q2CsJkFJ6xSGybBdq3DztQ0f4VsnY=";
-      };
-
-      vendorHash = "sha256-AimQsuBRhgpTY5rW8WRejCkx4s9Q9n+OuTf4XCrgpnE=";
-    }
-  );
+  amnezia-xray = callPackage ./xray-lib.nix { };
 
   amneziaPremiumConfig = fetchurl {
     url = "https://raw.githubusercontent.com/amnezia-vpn/amnezia-client-lite/f45d6b242c1ac635208a72914e8df76ccb3aa44c/macos-signed-build.sh";
@@ -81,35 +68,34 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "amnezia-vpn";
-  version = "4.8.11.4";
+  version = "4.8.14.1";
 
   src = fetchFromGitHub {
     owner = "amnezia-vpn";
     repo = "amnezia-client";
     tag = finalAttrs.version;
-    hash = "sha256-LNzXYNhW1fbQhEkailqmX69MgPGJfJAu6KhGh5oSlJc=";
+    hash = "sha256-NZku10mU6Psl03lT4ITYhjWDkKH70RAw+axUuKe22j0=";
     fetchSubmodules = true;
   };
 
   postPatch = ''
     substituteInPlace client/platforms/linux/daemon/wireguardutilslinux.cpp \
-      --replace-fail 'm_tunnel.start(appPath.filePath("../../client/bin/wireguard-go"), wgArgs);' 'm_tunnel.start("${awg-vendored}/bin/amneziawg-go", wgArgs);'
+      --replace-fail 'm_tunnel.start(appPath.filePath("../../client/bin/wireguard-go"), wgArgs);' 'm_tunnel.start("${amneziawg'}/bin/amneziawg-go", wgArgs);'
     substituteInPlace client/utilities.cpp \
       --replace-fail 'return Utils::executable("../../client/bin/openvpn", true);' 'return Utils::executable("${openvpn}/bin/openvpn", false);' \
-      --replace-fail 'return Utils::executable("../../client/bin/tun2socks", true);' 'return Utils::executable("${amnezia-tun2socks}/bin/amnezia-tun2socks", false);' \
+      --replace-fail 'return Utils::executable("../../client/bin/tun2socks", true);' 'return Utils::executable("${tun2socks'}/bin/tun2socks", false);' \
       --replace-fail 'return Utils::usrExecutable("wg-quick");' 'return Utils::executable("${wireguard-tools}/bin/wg-quick", false);'
-    substituteInPlace client/protocols/xrayprotocol.cpp \
-      --replace-fail 'return Utils::executable(QString("xray"), true);' 'return Utils::executable(QString("${amnezia-xray}/bin/xray"), false);'
     substituteInPlace client/protocols/openvpnovercloakprotocol.cpp \
       --replace-fail 'return Utils::executable(QString("/ck-client"), true);' 'return Utils::executable(QString("${cloak-pt}/bin/ck-client"), false);'
     substituteInPlace client/protocols/shadowsocksvpnprotocol.cpp \
       --replace-fail 'return Utils::executable(QString("/ss-local"), true);' 'return Utils::executable(QString("${shadowsocks-rust}/bin/sslocal"), false);'
     substituteInPlace client/configurators/openvpn_configurator.cpp \
-      --replace-fail ".arg(qApp->applicationDirPath());" ".arg(\"$out/libexec\");"
+      --replace-fail ".arg(qApp->applicationDirPath());" ".arg(\"$out/libexec\");" \
+      --replace-fail "int nVersion = 1;" "int nVersion = 0;"
     substituteInPlace client/ui/qautostart.cpp \
       --replace-fail "/usr/share/pixmaps/AmneziaVPN.png" "AmneziaVPN"
     substituteInPlace deploy/installer/config/AmneziaVPN.desktop.in \
-      --replace-fail "/usr/share/pixmaps/AmneziaVPN.png" "$out/share/pixmaps/AmneziaVPN.png"
+      --replace-fail "/usr/share/pixmaps/AmneziaVPN.png" "$out/share/icons/hicolor/512x512/apps/AmneziaVPN.png"
     substituteInPlace deploy/data/linux/AmneziaVPN.service \
       --replace-fail "ExecStart=/opt/AmneziaVPN/service/AmneziaVPN-service.sh" "ExecStart=$out/bin/AmneziaVPN-service" \
       --replace-fail "Environment=LD_LIBRARY_PATH=/opt/AmneziaVPN/client/lib" ""
@@ -123,7 +109,9 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace service/server/CMakeLists.txt \
       --replace-fail 'set(OPENSSL_INCLUDE_DIR "''${OPENSSL_ROOT_DIR}/linux/include")' 'set(OPENSSL_INCLUDE_DIR "${openssl.dev}/include")' \
       --replace-fail 'set(OPENSSL_LIB_CRYPTO_PATH "''${OPENSSL_ROOT_DIR}/linux/x86_64/libcrypto.a")' 'set(OPENSSL_LIB_CRYPTO_PATH "${openssl.out}/lib/libcrypto.so")' \
-      --replace-fail 'set(OPENSSL_USE_STATIC_LIBS TRUE)' 'set(OPENSSL_USE_STATIC_LIBS FALSE)'
+      --replace-fail 'set(OPENSSL_USE_STATIC_LIBS TRUE)' 'set(OPENSSL_USE_STATIC_LIBS FALSE)' \
+      --replace-fail 'set(AMNEZIA_XRAY_LIB_PATH "''${AMNEZIA_XRAY_ROOT_DIR}/linux/x86_64/amnezia_xray.a")' 'set(AMNEZIA_XRAY_LIB_PATH "${amnezia-xray}/lib/amnezia_xray.a")' \
+      --replace-fail 'set(AMNEZIA_XRAY_INCLUDE_DIR "''${AMNEZIA_XRAY_ROOT_DIR}/linux/x86_64")' 'set(AMNEZIA_XRAY_INCLUDE_DIR "${amnezia-xray}/include")'
   '';
 
   strictDeps = true;
@@ -151,30 +139,15 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/bin $out/libexec $out/share/applications $out/lib/systemd/system
-    install -m555 client/AmneziaVPN service/server/AmneziaVPN-service $out/bin/
-    install -m555 ../deploy/data/linux/client/bin/update-resolv-conf.sh $out/libexec/
-    install -m444 ../AppDir/AmneziaVPN.desktop $out/share/applications/
+    install -Dm555 client/AmneziaVPN service/server/AmneziaVPN-service -t $out/bin/
+    install -Dm555 ../deploy/data/linux/client/bin/update-resolv-conf.sh -t $out/libexec/
+    install -Dm444 ../AppDir/AmneziaVPN.desktop -t $out/share/applications/
     install -Dm444 ../deploy/data/linux/AmneziaVPN.png -t $out/share/icons/hicolor/512x512/apps
-    install -m444 ../deploy/data/linux/AmneziaVPN.service $out/lib/systemd/system/
+    install -Dm444 ../deploy/data/linux/AmneziaVPN.service -t $out/lib/systemd/system/
 
     runHook postInstall
   '';
 
-  passthru = {
-    inherit amnezia-tun2socks amnezia-xray awg-vendored;
-    updateScript = nix-update-script {
-      extraArgs = [
-        "--subpackage"
-        "amnezia-tun2socks"
-        "--subpackage"
-        "amnezia-xray"
-        "--subpackage"
-        "awg-vendored"
-      ];
-    };
-  };
-
   meta = {
     description = "Amnezia VPN Client";
     downloadPage = "https://amnezia.org/en/downloads";
diff --git a/pkgs/by-name/am/amnezia-vpn/xray-lib.nix b/pkgs/by-name/am/amnezia-vpn/xray-lib.nix
new file mode 100644
index 000000000000..b4f53602e556
--- /dev/null
+++ b/pkgs/by-name/am/amnezia-vpn/xray-lib.nix
@@ -0,0 +1,38 @@
+{
+  fetchFromGitHub,
+  buildGo126Module,
+}:
+
+buildGo126Module rec {
+  pname = "amnezia-xray";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "amnezia-vpn";
+    repo = "amnezia-xray-bindings";
+    tag = "v${version}";
+    hash = "sha256-HZ6qHHDMev8FoOIplWAaPOlCSfikpgKClvbxl+877S0=";
+  };
+
+  vendorHash = "sha256-ac+wJrwdTtLFJG+Ka1Ksb1P+3lI7sFwCh4Nr5+fPgq0=";
+
+  env.CGO_ENABLED = 1;
+
+  buildPhase = ''
+    runHook preBuild
+
+    mkdir -p build
+    go build -buildmode=c-archive -trimpath -ldflags="-w -s" -o build/amnezia_xray.a .
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm444 build/amnezia_xray.a -t $out/lib/
+    install -Dm444 build/amnezia_xray.h -t $out/include/
+
+    runHook postInstall
+  '';
+}
