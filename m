From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zap-chip-gui: remove
Date: Sat, 30 May 2026 20:53:32 +0000
Message-ID: <526127.patch.fec2da645a82@nixpkgs.nixlore.dev>
In-Reply-To: <526127@nixpkgs.nixlore.dev>
References: <526127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526127/commits/fec2da645a82daf7ac91e5a31aea3a138ab57a5f
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the gui starts up but does not seem functional. There is probably no
point in keeping the gui variant. home-assistant only needs the cli.
---
 pkgs/by-name/za/zap-chip/package.nix | 26 +-------------------------
 pkgs/top-level/aliases.nix           |  1 +
 pkgs/top-level/all-packages.nix      |  2 --
 3 files changed, 2 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/za/zap-chip/package.nix b/pkgs/by-name/za/zap-chip/package.nix
index dfb9b0a3967c..6602468b5aa9 100644
--- a/pkgs/by-name/za/zap-chip/package.nix
+++ b/pkgs/by-name/za/zap-chip/package.nix
@@ -2,11 +2,9 @@
   lib,
   stdenv,
   buildNpmPackage,
-  electron,
   fetchFromGitHub,
   writers,
   makeWrapper,
-  withGui ? false,
 }:
 
 buildNpmPackage rec {
@@ -55,35 +53,13 @@ buildNpmPackage rec {
       cat .version.json
     '';
 
-  postBuild = lib.optionalString withGui ''
-    npm exec electron-builder -- \
-      --dir \
-      -c.electronDist=${electron.dist} \
-      -c.electronVersion=${electron.version}
-  '';
-
   nativeBuildInputs = [ makeWrapper ];
 
   postInstall = ''
     # this file is also used at runtime
     install -m644 .version.json $out/lib/node_modules/zap/
-  ''
-  + lib.optionalString (!withGui) ''
     # home-assistant chip-* python packages need the executable under the name zap-cli
     mv $out/bin/zap $out/bin/zap-cli
-  ''
-  + lib.optionalString withGui ''
-    pushd dist/linux-*unpacked
-    mkdir -p $out/opt/zap-chip
-    cp -r locales resources{,.pak} $out/opt/zap-chip
-    popd
-
-    rm $out/bin/zap
-    makeWrapper '${lib.getExe electron}' "$out/bin/zap" \
-      --add-flags $out/opt/zap-chip/resources/app.asar \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
-      --set-default ELECTRON_IS_DEV 0 \
-      --inherit-argv0
   '';
 
   meta = {
@@ -92,7 +68,7 @@ buildNpmPackage rec {
     homepage = "https://github.com/project-chip/zap";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ symphorien ];
-    mainProgram = "zap" + lib.optionalString (!withGui) "-cli";
+    mainProgram = "zap-cli";
     broken = stdenv.hostPlatform.isDarwin;
   };
 }
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6d85a8eecd08..3ff87caead2e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2626,6 +2626,7 @@ mapAliases {
   zabbix72 = throw "'zabbix72' was removed as it has reached its end of life"; # Added 2026-02-11
   zandronum-alpha = throw "'zandronum-alpha' has been removed as it was broken and the stable version has caught up"; # Added 2025-10-19
   zandronum-alpha-server = throw "'zandronum-alpha-server' has been removed as it was broken and the stable version has caught up"; # Added 2025-10-19
+  zap-chip-gui = throw "the gui variant of zap-chip was removed as it was not really functional"; # Added 2026-05-30
   zbackup = throw "'zbackup' has been removed due to being unmaintained upstream"; # Added 2025-08-22
   zdoom = throw "'zdoom' has been removed as it was broken and unmaintained upstream. Consider using UZDoom instead."; # Added 2026-04-04
   zeal-qt5 = warnAlias "'zeal-qt5' has been removed from nixpkgs. Please use 'zeal' instead" zeal; # Added 2025-08-31
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 412eb9b256dd..6e75afea6859 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11778,8 +11778,6 @@ with pkgs;
 
   yamale = with python3Packages; toPythonApplication yamale;
 
-  zap-chip-gui = zap-chip.override { withGui = true; };
-
   myEnvFun = callPackage ../misc/my-env {
     inherit (stdenv) mkDerivation;
   };
