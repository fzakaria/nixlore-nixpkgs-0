From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beyond-all-reason: building directly from source
Date: Tue, 19 May 2026 22:55:43 +0000
Message-ID: <522095.patch.f06d2aa3bef5@nixpkgs.nixlore.dev>
In-Reply-To: <522095@nixpkgs.nixlore.dev>
References: <522095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522095/commits/f06d2aa3bef529a3849f4f599bd38ff77d8977b4
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6-luna)
---
 pkgs/by-name/be/beyond-all-reason/package.nix | 188 ++++++++++++++++--
 1 file changed, 166 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/be/beyond-all-reason/package.nix b/pkgs/by-name/be/beyond-all-reason/package.nix
index 380da7ac703e..19590cab0ca8 100644
--- a/pkgs/by-name/be/beyond-all-reason/package.nix
+++ b/pkgs/by-name/be/beyond-all-reason/package.nix
@@ -1,41 +1,185 @@
 {
   lib,
-  fetchurl,
-  appimageTools,
-  openal,
+  stdenv,
+  fetchFromGitHub,
+  buildNpmPackage,
+  fetchNpmDeps,
+  makeWrapper,
+  electron,
+  copyDesktopItems,
+  makeDesktopItem,
+
+  # Electron runtime deps (Linux-only; Electron uses Cocoa natively on macOS)
+  at-spi2-core ? null,
+  alsa-lib ? null,
+  cups ? null,
+  dbus ? null,
+  expat ? null,
+  gdk-pixbuf ? null,
+  glib ? null,
+  gtk3 ? null,
+  libdrm ? null,
+  libglvnd ? null,
+  libnotify ? null,
+  libpulseaudio ? null,
+  libxkbcommon ? null,
+  libxshmfence ? null,
+  mesa ? null,
+  nspr ? null,
+  nss ? null,
+  pango ? null,
+  pipewire ? null,
+  udev ? null,
+  xdg-utils ? null,
 }:
+
 let
-  version = "1.2988.0";
+  linuxBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    at-spi2-core
+    alsa-lib
+    cups
+    dbus
+    expat
+    gdk-pixbuf
+    glib
+    gtk3
+    libdrm
+    libglvnd
+    libnotify
+    libpulseaudio
+    libxkbcommon
+    libxshmfence
+    mesa
+    nspr
+    nss
+    pango
+    pipewire
+    udev
+    xdg-utils
+  ];
+in
+
+buildNpmPackage (finalAttrs: {
+  __structuredAttrs = true;
+
   pname = "beyond-all-reason";
+  version = "1.2988.0";
 
-  src = fetchurl {
-    url = "https://github.com/beyond-all-reason/BYAR-Chobby/releases/download/v${version}/Beyond-All-Reason-${version}.AppImage";
-    hash = "sha256-ZJW5BdxxqyrM2TJTO0SBp4BXt3ILyi77EZx73X8hqJE=";
+  src = fetchFromGitHub {
+    owner = "beyond-all-reason";
+    repo = "spring-launcher";
+    rev = "2c0a6e17b50ab04ea592c53963c571e5ccb071ba";
+    hash = "sha256-JfZQaFp81A9o69cJOc6YPop1pLP2sZvfiMjZCFd6+H4=";
   };
-  appimageContents = appimageTools.extract { inherit pname version src; };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
 
-  extraPkgs = pkgs: [ openal ];
+  passthru.chobby-src = fetchFromGitHub {
+    owner = "beyond-all-reason";
+    repo = "BYAR-Chobby";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-mqopt/ciIqr4lNHU8RzsZM/Eawt4hs24CmQ5Fszz+tA=";
+  };
+
+  # forceGitDeps is needed because register-scheme has install scripts
+  # but no lockfile.
+  npmDeps = fetchNpmDeps {
+    inherit (finalAttrs) src;
+    forceGitDeps = true;
+    hash = "sha256-m3M+fPz+2jDcE5ob4yrZJUCmGTji++YBYMacuV1I/UA=";
+  };
+
+  # he only dev dep is electron which we provide :)
+  npmInstallFlags = [ "--omit=dev" ];
+
+  # --ignore-scripts: electron's postinstall tries to fetch the binary via HTTPS
+  # which is a no
+  npmRebuildFlags = [ "--ignore-scripts" ];
 
-  extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/beyond-all-reason.desktop $out/share/applications/beyond-all-reason.desktop
-    install -m 444 -D ${appimageContents}/beyond-all-reason.png \
+  # it's an app so this doesn't apply
+  dontNpmBuild = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+    copyDesktopItems
+    electron
+  ];
+
+  buildInputs = linuxBuildInputs;
+
+  # Merge BAR-specific config and build assets from BYAR-Chobby into src/,
+  # then regenerate package.json
+  postPatch = ''
+    cp -r ${finalAttrs.passthru.chobby-src}/dist_cfg/* src/
+    cp -r ${finalAttrs.passthru.chobby-src}/build .
+
+    node build/make_package_json.js \
+      package.json src/config.json \
+      beyond-all-reason/spring-launcher ${finalAttrs.version}
+  '';
+
+  # The default npmInstallHook runs `npm pack` which doesn't fit the model
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/beyond-all-reason
+    cp -r src node_modules package.json $out/lib/beyond-all-reason/
+    cp -r bin $out/lib/beyond-all-reason/
+
+    install -Dm644 ${finalAttrs.passthru.chobby-src}/dist_cfg/build/icon.png \
       $out/share/icons/hicolor/256x256/apps/beyond-all-reason.png
-    substituteInPlace $out/share/applications/beyond-all-reason.desktop \
-      --replace-fail 'Exec=AppRun' 'Exec=beyond-all-reason'
+
+    mkdir -p $out/bin
+    makeWrapper ${lib.getExe electron} $out/bin/beyond-all-reason \
+      --add-flags "$out/lib/beyond-all-reason" \
+      --add-flags "--disable-launcher-update" \
+      --add-flags "-w \$XDG_DATA_HOME" \
+      ${lib.optionalString stdenv.hostPlatform.isLinux "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath linuxBuildInputs}"} \
+      --set ELECTRON_IS_DEV 0 \
+      --set NODE_ENV production
+
+    runHook postInstall
   '';
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "beyond-all-reason";
+      exec = "beyond-all-reason";
+      icon = "beyond-all-reason";
+      desktopName = "Beyond All Reason";
+      comment = finalAttrs.meta.description;
+      categories = [
+        "Game"
+        "StrategyGame"
+      ];
+      keywords = [
+        "bar"
+        "rts"
+      ];
+      type = "Application";
+    })
+  ];
+
   meta = {
+    description = "Free real-time strategy game with grand scale and full physical simulation in a sci-fi setting";
+    longDescription = ''
+      Beyond All Reason (BAR) is a free and open-source real-time strategy
+      game built on the Recoil engine. It features massive battles with
+      hundreds of units, full ballistic physics, terrain deformation, and
+      realistic projectile simulation. Set in a sci-fi universe, BAR is
+      inspired by the Total Annihilation and Supreme Commander series and
+      supports naval, aerial, and orbital warfare alongside traditional
+      ground combat.
+    '';
     homepage = "https://www.beyondallreason.info/";
-    downloadPage = "https://www.beyondallreason.info/download";
-    changelog = "https://github.com/beyond-all-reason/BYAR-Chobby/releases/tag/v${version}";
-    description = "Free Real Time Strategy Game with a grand scale and full physical simulation in a sci-fi setting";
+    changelog = "https://github.com/beyond-all-reason/BYAR-Chobby/releases";
     license = lib.licenses.gpl2Plus;
-    platforms = [ "x86_64-linux" ];
+    mainProgram = "beyond-all-reason";
+    platforms = lib.platforms.unix;
+
+    # Due to lack of openGL 4.3+ support
+    badPlatforms = lib.platforms.darwin;
     maintainers = with lib.maintainers; [
       kiyotoko
+      philocalyst
     ];
   };
-}
+})
