From: "jasonxue" <jason@xuechunxi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] karabiner-elements: add old versions to support old darwin systems
Date: Sat, 20 Sep 2025 03:58:51 +0000
Message-ID: <444519.patch.2c44e9bda44b@nixpkgs.nixlore.dev>
In-Reply-To: <444519@nixpkgs.nixlore.dev>
References: <444519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444519/commits/2c44e9bda44b298d3d7f90ebf1f7b20723557409
X-GitHub-Login: jasonxue1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/karabiner-elements/default.nix       |  24 ++++
 .../misc/karabiner-elements/generic.nix       |  72 ++++++++++++
 pkgs/by-name/cl/clash-verge-rev/package.nix   | 104 ++++++++++++------
 .../by-name/ka/karabiner-elements/package.nix |  69 ------------
 pkgs/top-level/all-packages.nix               |   6 +
 5 files changed, 173 insertions(+), 102 deletions(-)
 create mode 100644 pkgs/applications/misc/karabiner-elements/default.nix
 create mode 100644 pkgs/applications/misc/karabiner-elements/generic.nix
 delete mode 100644 pkgs/by-name/ka/karabiner-elements/package.nix

diff --git a/pkgs/applications/misc/karabiner-elements/default.nix b/pkgs/applications/misc/karabiner-elements/default.nix
new file mode 100644
index 000000000000..587819951ffa
--- /dev/null
+++ b/pkgs/applications/misc/karabiner-elements/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  callPackage,
+}:
+let
+  inherit (lib) mapAttrs' nameValuePair;
+
+  variants = {
+    "14" = {
+      version = "14.13.0";
+      hash = "sha256-gmJwoht/Tfm5qMecmq1N6PSAIfWOqsvuHU8VDJY8bLw=";
+    };
+    "15" = {
+      version = "15.5.0";
+      hash = "sha256-96NQxmnU1W/g2O1Ll7qsslclFzsBPnHDJ+hmNpaUUXA=";
+    };
+  };
+
+  callKarabinerElements = variant: callPackage ./generic.nix { inherit (variant) version hash; };
+  mkKarabinerElements =
+    versionSuffix: variant:
+    nameValuePair "karabiner-elements_${versionSuffix}" (callKarabinerElements variant);
+in
+mapAttrs' mkKarabinerElements variants
diff --git a/pkgs/applications/misc/karabiner-elements/generic.nix b/pkgs/applications/misc/karabiner-elements/generic.nix
new file mode 100644
index 000000000000..f7f5b78a86f3
--- /dev/null
+++ b/pkgs/applications/misc/karabiner-elements/generic.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cpio,
+  xar,
+  undmg,
+  nix-update-script,
+  version,
+  hash,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "karabiner-elements";
+  inherit version;
+
+  src = fetchurl {
+    url = "https://github.com/pqrs-org/Karabiner-Elements/releases/download/v${finalAttrs.version}/Karabiner-Elements-${finalAttrs.version}.dmg";
+    inherit hash;
+  };
+
+  outputs = [
+    "out"
+    "driver"
+  ];
+
+  nativeBuildInputs = [
+    cpio
+    xar
+    undmg
+  ];
+
+  unpackPhase = ''
+    undmg $src
+    xar -xf Karabiner-Elements.pkg
+    cd Installer.pkg
+    zcat Payload | cpio -i
+    cd ../Karabiner-DriverKit-VirtualHIDDevice.pkg
+    zcat Payload | cpio -i
+    cd ..
+  '';
+
+  sourceRoot = ".";
+
+  postPatch = ''
+    shopt -s globstar
+    for f in *.pkg/Library/**/Launch{Agents,Daemons}/*.plist; do
+      substituteInPlace "$f" \
+        --replace-fail "/Library/" "$out/Library/"
+    done
+  '';
+
+  installPhase = ''
+    mkdir -p $out $driver
+    cp -R Installer.pkg/Applications Installer.pkg/Library $out
+    cp -R Karabiner-DriverKit-VirtualHIDDevice.pkg/Applications Karabiner-DriverKit-VirtualHIDDevice.pkg/Library $driver
+
+    cp "$out/Library/Application Support/org.pqrs/Karabiner-Elements/package-version" "$out/Library/Application Support/org.pqrs/Karabiner-Elements/version"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/pqrs-org/Karabiner-Elements/releases/tag/v${finalAttrs.version}";
+    description = "Powerful utility for keyboard customization on macOS Ventura (13) or later";
+    homepage = "https://karabiner-elements.pqrs.org/";
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [
+      jasonxue1
+    ];
+    platforms = lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/by-name/cl/clash-verge-rev/package.nix b/pkgs/by-name/cl/clash-verge-rev/package.nix
index 28d6cb31b733..4205555627a6 100644
--- a/pkgs/by-name/cl/clash-verge-rev/package.nix
+++ b/pkgs/by-name/cl/clash-verge-rev/package.nix
@@ -9,18 +9,13 @@
   v2ray-geoip,
   v2ray-domain-list-community,
   libsoup,
+  undmg,
+  fetchurl,
 }:
 let
   pname = "clash-verge-rev";
   version = "2.4.2";
 
-  src = fetchFromGitHub {
-    owner = "clash-verge-rev";
-    repo = "clash-verge-rev";
-    tag = "v${version}";
-    hash = "sha256-HBWvk6bX0GjU/yvUejYgTQM8/IP5dYVrf30wNzgWv0s=";
-  };
-
   src-service = fetchFromGitHub {
     owner = "clash-verge-rev";
     repo = "clash-verge-service";
@@ -54,6 +49,31 @@ let
       ;
   };
 
+  src-linux = {
+    src = fetchFromGitHub {
+      owner = "clash-verge-rev";
+      repo = "clash-verge-rev";
+      tag = "v${version}";
+      hash = "sha256-HBWvk6bX0GjU/yvUejYgTQM8/IP5dYVrf30wNzgWv0s=";
+    };
+  };
+  src-darwin = {
+    aarch64-darwin = {
+      src = fetchurl {
+        url = "https://github.com/clash-verge-rev/clash-verge-rev/releases/download/v${version}/Clash.Verge_${version}_aarch64.dmg";
+        sha256 = "sha256-V7COnyVLsaNcHHr8iK9X2a3ZapUrFavQx9ycYrEojmY=";
+      };
+    };
+    x86_64-darwin = {
+      src = fetchurl {
+        url = "https://github.com/clash-verge-rev/clash-verge-rev/releases/download/v${version}/Clash.Verge_${version}_x64.dmg";
+        sha256 = "sha256-Gk6l7yuja9/6wI1KODHyYP2VG7YoUEz9wVKNry/kPJE";
+      };
+    };
+  };
+  source = if stdenv.isDarwin then src-darwin.${stdenv.hostPlatform.system} else src-linux;
+  inherit (source) src;
+
   meta = {
     description = "Clash GUI based on tauri";
     homepage = "https://github.com/clash-verge-rev/clash-verge-rev";
@@ -66,35 +86,53 @@ let
     maintainers = with lib.maintainers; [
       hhr2020
     ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 in
-stdenv.mkDerivation {
-  inherit
-    pname
-    src
-    version
-    meta
-    ;
+if stdenv.isLinux then
+  stdenv.mkDerivation {
+    inherit
+      pname
+      src
+      version
+      meta
+      ;
 
-  nativeBuildInputs = [
-    wrapGAppsHook3
-  ];
+    nativeBuildInputs = [
+      wrapGAppsHook3
+    ];
 
-  installPhase = ''
-    runHook preInstall
+    installPhase = ''
+      runHook preInstall
 
-    mkdir -p $out/{bin,share,lib/Clash\ Verge/resources}
-    cp -r ${unwrapped}/share/* $out/share
-    cp -r ${unwrapped}/bin/clash-verge $out/bin/clash-verge
-    # This can't be symbol linked. It will find mihomo in its runtime path
-    cp ${service}/bin/clash-verge-service $out/bin/clash-verge-service
-    ln -s ${mihomo}/bin/mihomo $out/bin/verge-mihomo
-    # people who want to use alpha build show override mihomo themselves. The alpha core entry was removed in clash-verge.
-    ln -s ${v2ray-geoip}/share/v2ray/geoip.dat $out/lib/Clash\ Verge/resources/geoip.dat
-    ln -s ${v2ray-domain-list-community}/share/v2ray/geosite.dat $out/lib/Clash\ Verge/resources/geosite.dat
-    ln -s ${dbip-country-lite.mmdb} $out/lib/Clash\ Verge/resources/Country.mmdb
+      mkdir -p $out/{bin,share,lib/Clash\ Verge/resources}
+      cp -r ${unwrapped}/share/* $out/share
+      cp -r ${unwrapped}/bin/clash-verge $out/bin/clash-verge
+      # This can't be symbol linked. It will find mihomo in its runtime path
+      cp ${service}/bin/clash-verge-service $out/bin/clash-verge-service
+      ln -s ${mihomo}/bin/mihomo $out/bin/verge-mihomo
+      # people who want to use alpha build show override mihomo themselves. The alpha core entry was removed in clash-verge.
+      ln -s ${v2ray-geoip}/share/v2ray/geoip.dat $out/lib/Clash\ Verge/resources/geoip.dat
+      ln -s ${v2ray-domain-list-community}/share/v2ray/geosite.dat $out/lib/Clash\ Verge/resources/geosite.dat
+      ln -s ${dbip-country-lite.mmdb} $out/lib/Clash\ Verge/resources/Country.mmdb
 
-    runHook postInstall
-  '';
-}
+      runHook postInstall
+    '';
+  }
+else
+  stdenv.mkDerivation {
+    inherit
+      pname
+      version
+      src
+      meta
+      ;
+    nativeBuildInputs = [ undmg ];
+    sourceRoot = ".";
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out/Applications
+      cp -R "Clash Verge.app" "$out/Applications/Clash Verge.app"
+      runHook postInstall
+    '';
+  }
diff --git a/pkgs/by-name/ka/karabiner-elements/package.nix b/pkgs/by-name/ka/karabiner-elements/package.nix
deleted file mode 100644
index 1377ccd15a08..000000000000
--- a/pkgs/by-name/ka/karabiner-elements/package.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cpio,
-  xar,
-  undmg,
-  nix-update-script,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "karabiner-elements";
-  version = "15.5.0";
-
-  src = fetchurl {
-    url = "https://github.com/pqrs-org/Karabiner-Elements/releases/download/v${finalAttrs.version}/Karabiner-Elements-${finalAttrs.version}.dmg";
-    hash = "sha256-96NQxmnU1W/g2O1Ll7qsslclFzsBPnHDJ+hmNpaUUXA=";
-  };
-
-  outputs = [
-    "out"
-    "driver"
-  ];
-
-  nativeBuildInputs = [
-    cpio
-    xar
-    undmg
-  ];
-
-  unpackPhase = ''
-    undmg $src
-    xar -xf Karabiner-Elements.pkg
-    cd Installer.pkg
-    zcat Payload | cpio -i
-    cd ../Karabiner-DriverKit-VirtualHIDDevice.pkg
-    zcat Payload | cpio -i
-    cd ..
-  '';
-
-  sourceRoot = ".";
-
-  postPatch = ''
-    shopt -s globstar
-    for f in *.pkg/Library/**/Launch{Agents,Daemons}/*.plist; do
-      substituteInPlace "$f" \
-        --replace-fail "/Library/" "$out/Library/"
-    done
-  '';
-
-  installPhase = ''
-    mkdir -p $out $driver
-    cp -R Installer.pkg/Applications Installer.pkg/Library $out
-    cp -R Karabiner-DriverKit-VirtualHIDDevice.pkg/Applications Karabiner-DriverKit-VirtualHIDDevice.pkg/Library $driver
-
-    cp "$out/Library/Application Support/org.pqrs/Karabiner-Elements/package-version" "$out/Library/Application Support/org.pqrs/Karabiner-Elements/version"
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    changelog = "https://github.com/pqrs-org/Karabiner-Elements/releases/tag/v${finalAttrs.version}";
-    description = "Powerful utility for keyboard customization on macOS Ventura (13) or later";
-    homepage = "https://karabiner-elements.pqrs.org/";
-    license = lib.licenses.unlicense;
-    maintainers = [ ];
-    platforms = lib.platforms.darwin;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f2148de80af5..54708b677a7f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12083,6 +12083,12 @@ with pkgs;
   linkerd_edge = callPackage ../applications/networking/cluster/linkerd/edge.nix { };
   linkerd_stable = linkerd;
 
+  inherit (callPackage ../applications/misc/karabiner-elements { })
+    karabiner-elements_14
+    karabiner-elements_15
+    ;
+  karabiner-elements = karabiner-elements_15;
+
   kuma = callPackage ../applications/networking/cluster/kuma { isFull = true; };
   kuma-experimental = callPackage ../applications/networking/cluster/kuma {
     isFull = true;
