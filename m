From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bloodhound: drop
Date: Wed, 09 Sep 2026 03:04:41 +0000
Message-ID: <561489.patch.2373306db7f3@nixpkgs.nixlore.dev>
In-Reply-To: <561489@nixpkgs.nixlore.dev>
References: <561489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561489/commits/2373306db7f387fe434c8857cd544874def2f808
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uses Electron 11 and upstream is archived.
Large security risk.
---
 pkgs/by-name/bl/bloodhound/package.nix | 145 -------------------------
 pkgs/top-level/aliases.nix             |   1 +
 2 files changed, 1 insertion(+), 145 deletions(-)
 delete mode 100644 pkgs/by-name/bl/bloodhound/package.nix

diff --git a/pkgs/by-name/bl/bloodhound/package.nix b/pkgs/by-name/bl/bloodhound/package.nix
deleted file mode 100644
index 10f8ecc2cad2..000000000000
--- a/pkgs/by-name/bl/bloodhound/package.nix
+++ /dev/null
@@ -1,145 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchzip,
-  makeWrapper,
-  alsa-lib,
-  at-spi2-atk,
-  at-spi2-core,
-  atk,
-  cairo,
-  cups,
-  dbus,
-  expat,
-  fontconfig,
-  freetype,
-  gdk-pixbuf,
-  glib,
-  gtk3,
-  libGL,
-  libappindicator,
-  libdrm,
-  libnotify,
-  libpulseaudio,
-  libuuid,
-  libxcb,
-  libxkbcommon,
-  libxshmfence,
-  libgbm,
-  nspr,
-  nss,
-  pango,
-  systemd,
-  udev,
-  unzip,
-  xdg-utils,
-  libxtst,
-  libxscrnsaver,
-  libxrender,
-  libxrandr,
-  libxi,
-  libxfixes,
-  libxext,
-  libxdamage,
-  libxcursor,
-  libxcomposite,
-  libx11,
-  libxkbfile,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "bloodhound";
-  version = "4.3.1";
-
-  src = fetchzip {
-    url = "https://github.com/SpecterOps/BloodHound-Legacy/releases/download/v${finalAttrs.version}/BloodHound-linux-x64.zip";
-    hash = "sha256-gGfZ5Mj8rmz3dwKyOitRExkgOmSVDOqKpPxvGlE4izw=";
-  };
-
-  rpath = lib.makeLibraryPath [
-    alsa-lib
-    at-spi2-atk
-    at-spi2-core
-    atk
-    cairo
-    cups
-    dbus
-    expat
-    fontconfig
-    freetype
-    gdk-pixbuf
-    glib
-    gtk3
-    libGL
-    libappindicator
-    libdrm
-    libnotify
-    libpulseaudio
-    libuuid
-    libxcb
-    libxkbcommon
-    libgbm
-    nspr
-    nss
-    pango
-    systemd
-    (lib.getLib stdenv.cc.cc)
-    udev
-    libx11
-    libxscrnsaver
-    libxcomposite
-    libxcursor
-    libxdamage
-    libxext
-    libxfixes
-    libxi
-    libxrandr
-    libxrender
-    libxtst
-    libxkbfile
-    libxshmfence
-  ];
-
-  buildInputs = [
-    gtk3 # needed for GSETTINGS_SCHEMAS_PATH
-  ];
-
-  nativeBuildInputs = [
-    makeWrapper
-    unzip
-  ];
-
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/{bin,/lib/BloodHound}
-    mv * $out/lib/BloodHound
-    chmod +x $out/lib/BloodHound/BloodHound
-
-    patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} \
-       $out/lib/BloodHound/BloodHound --set-rpath ${finalAttrs.rpath}:$out/lib/BloodHound \
-       --add-needed libudev.so # Needed to fix trace trap (core dump)
-
-    makeWrapper $out/lib/BloodHound/BloodHound $out/bin/BloodHound \
-      --prefix XDG_DATA_DIRS : $GSETTINGS_SCHEMAS_PATH \
-      --suffix PATH : ${lib.makeBinPath [ xdg-utils ]} \
-      --append-flags "--in-process-gpu" # fix for sandbox issues
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Active Directory reconnaissance and attack path management tool";
-    homepage = "https://github.com/SpecterOps/BloodHound-Legacy";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    changelog = "https://github.com/SpecterOps/BloodHound-Legacy/releases/tag/v${finalAttrs.version}";
-    downloadPage = "https://github.com/SpecterOps/BloodHound-Legacy/releases";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ akechishiro ];
-    platforms = [ "x86_64-linux" ];
-    mainProgram = "BloodHound";
-    knownVulnerabilities = [
-      "upstream is deprecated, using Electron 11 which was EOL in 2021"
-    ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3c071c369a2b..32ee230cd4f4 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -428,6 +428,7 @@ mapAliases {
   blender-hip = throw "blender-hip has been removed in favor of setting `config.rocmSupport = true` or using `pkgsRocm.blender`"; # Added 2026-01-04
   blender-with-packages = throw "blender-with-packages is deprecated in favor of blender.withPackages, e.g. `blender.withPackages(ps: [ ps.foobar ])`"; # Converted to throw 2025-10-26
   blockbench-electron = throw "'blockbench-electron' has been renamed to/replaced by 'blockbench'"; # Converted to throw 2025-10-27
+  bloodhound = throw "'bloodhound's upstream is archived, and the package is running on Electron 11"; # Added 2025-09-08
   bloomeetunes = throw "bloomeetunes is unmaintained and has been removed"; # Added 2025-08-26
   blueberry = throw "'blueberry' has been removed as it is unmaintained upstream. Consider using blueman instead"; # Added 2026-03-09
   bmap-tools = throw "'bmap-tools' has been renamed to/replaced by 'bmaptool'"; # Converted to throw 2025-10-27
