From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roam-research: drop
Date: Sat, 16 May 2026 16:48:40 +0000
Message-ID: <521013.patch.3c86c957b946@nixpkgs.nixlore.dev>
In-Reply-To: <521013@nixpkgs.nixlore.dev>
References: <521013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521013/commits/3c86c957b946fe01328c455883ba95e14aca4691
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the package has not been updated in 10 months and the source urls are dead

the maintainer @dbalan hasn't updated the package in 2 years
---
 pkgs/by-name/ro/roam-research/common.nix  |  18 ----
 pkgs/by-name/ro/roam-research/darwin.nix  |  42 ---------
 pkgs/by-name/ro/roam-research/linux.nix   | 106 ----------------------
 pkgs/by-name/ro/roam-research/package.nix |   8 --
 pkgs/top-level/aliases.nix                |   1 +
 5 files changed, 1 insertion(+), 174 deletions(-)
 delete mode 100644 pkgs/by-name/ro/roam-research/common.nix
 delete mode 100644 pkgs/by-name/ro/roam-research/darwin.nix
 delete mode 100644 pkgs/by-name/ro/roam-research/linux.nix
 delete mode 100644 pkgs/by-name/ro/roam-research/package.nix

diff --git a/pkgs/by-name/ro/roam-research/common.nix b/pkgs/by-name/ro/roam-research/common.nix
deleted file mode 100644
index d284c83ee5aa..000000000000
--- a/pkgs/by-name/ro/roam-research/common.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{ fetchurl }:
-let
-  pname = "roam-research";
-  version = "0.0.24";
-in
-{
-  inherit pname version;
-  sources = {
-    aarch64-darwin = fetchurl {
-      url = "https://roam-electron-deploy.s3.us-east-2.amazonaws.com/Roam+Research-${version}-arm64.dmg";
-      hash = "sha256-fPtJAKfh65/dEryi0kdg+1hLfdvzBU87uS0y6eaaVy4=";
-    };
-    x86_64-linux = fetchurl {
-      url = "https://roam-electron-deploy.s3.us-east-2.amazonaws.com/${pname}_${version}_amd64.deb";
-      hash = "sha256-vpceynkr0/IOSqdmtVxKliSIJEGvLhczqgrsQyqPVIo=";
-    };
-  };
-}
diff --git a/pkgs/by-name/ro/roam-research/darwin.nix b/pkgs/by-name/ro/roam-research/darwin.nix
deleted file mode 100644
index 00603c518486..000000000000
--- a/pkgs/by-name/ro/roam-research/darwin.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  stdenv,
-  _7zz,
-  fetchurl,
-}:
-let
-  common = import ./common.nix { inherit fetchurl; };
-  inherit (stdenv.hostPlatform) system;
-in
-stdenv.mkDerivation rec {
-  inherit (common) pname version;
-  src = common.sources.${system} or (throw "Source for ${pname} is not available for ${system}");
-
-  appName = "Roam Research";
-
-  sourceRoot = ".";
-
-  nativeBuildInputs = [ _7zz ];
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p "$out/Applications"
-    cp -R *.app "$out/Applications"
-
-    mkdir -p $out/bin
-    ln -s "$out/Applications/${appName}.app/Contents/MacOS/${appName}" "$out/bin/${appName}"
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Note-taking tool for networked thought";
-    homepage = "https://roamresearch.com/";
-    maintainers = with lib.maintainers; [ dbalan ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfree;
-    platforms = [
-      "aarch64-darwin"
-    ];
-    mainProgram = "roam-research";
-  };
-}
diff --git a/pkgs/by-name/ro/roam-research/linux.nix b/pkgs/by-name/ro/roam-research/linux.nix
deleted file mode 100644
index 775f412f3206..000000000000
--- a/pkgs/by-name/ro/roam-research/linux.nix
+++ /dev/null
@@ -1,106 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  alsa-lib,
-  atk,
-  cairo,
-  cups,
-  dbus,
-  dpkg,
-  expat,
-  gdk-pixbuf,
-  glib,
-  gtk3,
-  libx11,
-  libxscrnsaver,
-  libxcomposite,
-  libxcursor,
-  libxdamage,
-  libxext,
-  libxfixes,
-  libxi,
-  libxrandr,
-  libxrender,
-  libxtst,
-  libdrm,
-  libpulseaudio,
-  libxcb,
-  libxkbcommon,
-  libxshmfence,
-  libgbm,
-  nspr,
-  nss,
-  pango,
-  udev,
-}:
-
-let
-  common = import ./common.nix { inherit fetchurl; };
-  inherit (stdenv.hostPlatform) system;
-  libPath = lib.makeLibraryPath [
-    alsa-lib
-    atk
-    cairo
-    cups
-    dbus
-    expat
-    gdk-pixbuf
-    glib
-    gtk3
-    libx11
-    libxcomposite
-    libxdamage
-    libxext
-    libxfixes
-    libxi
-    libxrandr
-    libdrm
-    libxcb
-    libxkbcommon
-    libxshmfence
-    libgbm
-    nspr
-    nss
-    pango
-    stdenv.cc.cc
-    libxscrnsaver
-    libxcursor
-    libxrender
-    libxtst
-    libpulseaudio
-    udev
-  ];
-in
-stdenv.mkDerivation rec {
-  inherit (common) pname version;
-  src = common.sources.${system} or (throw "Source for ${pname} is not available for ${system}");
-
-  nativeBuildInputs = [ dpkg ];
-
-  installPhase = ''
-    mkdir -p "$out/bin"
-    mv opt "$out/"
-
-    ln -s "$out/opt/Roam Research/roam-research" "$out/bin/roam-research"
-    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" --set-rpath "${libPath}:$out/opt/Roam Research:\$ORIGIN" "$out/opt/Roam Research/roam-research"
-
-    mv usr/* "$out/"
-
-    substituteInPlace $out/share/applications/roam-research.desktop \
-      --replace "/opt/Roam Research/roam-research" "roam-research"
-  '';
-
-  # autoPatchelfHook/patchelf are not used because they cause the binary to coredump.
-  dontPatchELF = true;
-
-  meta = {
-    description = "Note-taking tool for networked thought";
-    homepage = "https://roamresearch.com/";
-    maintainers = with lib.maintainers; [ dbalan ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfree;
-    platforms = [ "x86_64-linux" ];
-    mainProgram = "roam-research";
-  };
-}
diff --git a/pkgs/by-name/ro/roam-research/package.nix b/pkgs/by-name/ro/roam-research/package.nix
deleted file mode 100644
index 3edbbe1a5081..000000000000
--- a/pkgs/by-name/ro/roam-research/package.nix
+++ /dev/null
@@ -1,8 +0,0 @@
-{ stdenv, callPackage, ... }@args:
-let
-  extraArgs = removeAttrs args [ "callPackage" ];
-in
-if stdenv.hostPlatform.isDarwin then
-  callPackage ./darwin.nix (extraArgs // { })
-else
-  callPackage ./linux.nix (extraArgs // { })
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4aad78ad89c0..fe34a39ff4e3 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2148,6 +2148,7 @@ mapAliases {
   rke2_1_31 = throw "'rke2_1_31' has been removed from nixpkgs as it has reached end of life"; # Added 2025-12-08
   rke2_1_32 = throw "'rke2_1_32' has been removed from nixpkgs as it has reached end of life"; # Added 2026-04-04
   rl_json = throw "'rl_json' has been renamed to/replaced by 'tclPackages.rl_json'"; # Converted to throw 2025-10-27
+  roam-research = throw "'roam-research' has been removed from nixpkgs due to lack of maintenance"; # Added 2026-08-14
   rockbox_utility = throw "'rockbox_utility' has been renamed to/replaced by 'rockbox-utility'"; # Converted to throw 2025-10-27
   rockcraft = throw "rockcraft was removed in Sep 25 following removal of LXD from nixpkgs"; # Added 2025-09-18
   rofi-emoji-wayland = throw "'rofi-emoji-wayland' has been merged into `rofi-emoji as 'rofi-wayland' has been merged into 'rofi'"; # Added 2025-09-06
