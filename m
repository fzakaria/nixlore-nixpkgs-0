From: "Kevin Menard" <kevin@nirvdrum.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastmail-desktop: 1.4.0 -> 1.6.0
Date: Sat, 08 Aug 2026 18:47:26 +0000
Message-ID: <550556.patch.4c6df6729546@nixpkgs.nixlore.dev>
In-Reply-To: <550556@nixpkgs.nixlore.dev>
References: <550556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550556/commits/4c6df6729546cf35a3cb8499584348e953c9674a
X-GitHub-Login: nirvdrum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fastmail unpublished the 1.4.0 release, so the previous download URLs now return 404 and the package could no longer be built. The update script was run against the current latest metadata, which points to 1.6.0 for all three platforms, and the new hashes were verified against the published latest-linux.yml, latest-linux-arm64.yml, and latest-mac.yml manifests.

The 1.6.0 AppImages no longer bundle the musl variants of sharp, so the preFixup hook that removed them is no longer needed.

The bundled sharp libraries can also no longer be rewritten with patchelf, which means autoPatchelfHook has to go. Its _init routine lives at file offset 0x25c in libvips-cpp, inside the region patchelf overwrites when it relocates the string table, and the rewritten library segfaults when electron loads it.

Dropping the hook on its own would leave sharp unable to load at all. The libraries find each other through $ORIGIN-relative runpaths and pick up libgcc_s and glibc from electron, but nothing supplies libstdc++: electron does not link it, and while electron's own libstdc++ directory appears in its DT_RUNPATH, the loader does not consult a RUNPATH when resolving the dependencies of a dlopen'd object. Loading sharp therefore failed with "ERR_DLOPEN_FAILED: libstdc++.so.6: cannot open shared object file". The failure was quiet, because the app's sharp-shim.js catches it and carries on with image processing disabled, but it also reported the error to Fastmail's Sentry on every launch.

Passing the libstdc++ directory through LD_LIBRARY_PATH in the wrapper resolves the dependency without touching the libraries, so sharp loads and libvips-cpp stays intact.

Assisted-by: opencode-zen/deepseek-v4-flash-free
Assisted-by: Claude Code/claude-opus-5
---
 pkgs/by-name/fa/fastmail-desktop/linux.nix   | 34 +++++++-------------
 pkgs/by-name/fa/fastmail-desktop/sources.nix | 20 ++++++------
 2 files changed, 21 insertions(+), 33 deletions(-)

diff --git a/pkgs/by-name/fa/fastmail-desktop/linux.nix b/pkgs/by-name/fa/fastmail-desktop/linux.nix
index b973981b57f1..fcb96fd1ec23 100644
--- a/pkgs/by-name/fa/fastmail-desktop/linux.nix
+++ b/pkgs/by-name/fa/fastmail-desktop/linux.nix
@@ -1,17 +1,16 @@
 {
+  lib,
   pname,
   version,
   src,
   passthru,
   meta,
+  stdenv,
   stdenvNoCC,
   appimageTools,
   asar,
-  autoPatchelfHook,
   makeWrapper,
   electron,
-  libgcc,
-  vips,
 }:
 let
   appimageContents = appimageTools.extract { inherit pname version src; };
@@ -26,15 +25,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     asar
-    autoPatchelfHook
     makeWrapper
   ];
 
-  buildInputs = [
-    libgcc
-    vips
-  ];
-
   installPhase = ''
     runHook preInstall
 
@@ -56,8 +49,17 @@ stdenvNoCC.mkDerivation (finalAttrs: {
         "$out/share/icons/hicolor/$resdir/apps/fastmail.png"
     done
 
+    # The bundled sharp libraries need libstdc++, which electron neither links
+    # nor exposes to dlopen: its libstdc++ directory is listed in DT_RUNPATH,
+    # and the loader does not consult a RUNPATH when resolving the
+    # dependencies of a dlopen'd object.  It has to be supplied through
+    # LD_LIBRARY_PATH rather than by rewriting the libraries with patchelf,
+    # because patchelf corrupts libvips-cpp: its _init routine lives at file
+    # offset 0x25c, inside the region patchelf overwrites when it relocates
+    # the string table, and the rewritten library segfaults on load.
     makeWrapper "${electron}/bin/electron" "$out/bin/fastmail" \
       --add-flags "$out/opt/fastmail/app.asar.unpacked" \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ (lib.getLib stdenv.cc.cc) ]}" \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-wayland-ime=true --wayland-text-input-version=3}}" \
       --set-default ELECTRON_IS_DEV 0 \
       --inherit-argv0
@@ -65,20 +67,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  # remove musl-libc dependencies before the autoPatchelfHook
-  preFixup =
-    let
-      suffix =
-        {
-          aarch64-linux = "arm64";
-          x86_64-linux = "x64";
-        }
-        .${stdenvNoCC.targetPlatform.system};
-    in
-    ''
-      rm -r "$out/opt/fastmail/app.asar.unpacked/node_modules/@img/"{sharp-linuxmusl-${suffix},sharp-libvips-linuxmusl-${suffix}}
-    '';
-
   meta = meta // {
     mainProgram = "fastmail";
   };
diff --git a/pkgs/by-name/fa/fastmail-desktop/sources.nix b/pkgs/by-name/fa/fastmail-desktop/sources.nix
index 380636526ff8..eadad16b5af8 100644
--- a/pkgs/by-name/fa/fastmail-desktop/sources.nix
+++ b/pkgs/by-name/fa/fastmail-desktop/sources.nix
@@ -1,26 +1,26 @@
 # Generated by ./update.sh - do not update manually!
-# Last updated: 2026-07-11
+# Last updated: 2026-08-25
 { fetchurl, fetchzip }:
 {
   aarch64-darwin = {
-    version = "1.4.0";
+    version = "1.6.0";
     src = fetchurl {
-      url = "https://dl.fastmailcdn.com/desktop/production/mac/arm64/Fastmail-1.4.0-arm64-mac.zip";
-      hash = "sha512-QyZZu6pwFJ0SkVye0/OtvNTligl6qKsYbpJfdPeHojPj+OqVyV8bavz15Lest+v7ALJhACZ3x+2kBiWa0ZCSow==";
+      url = "https://dl.fastmailcdn.com/desktop/production/mac/arm64/Fastmail-1.6.0-arm64-mac.zip";
+      hash = "sha512-Nl7FDrcMjqP7R/Kgsdq+P6JKJgZTzNfib0FbqMTQuKIj8P6+8OR05zJjMZGK75mwlQW/z/W/u6vwsppYGYfD6A==";
     };
   };
   aarch64-linux = {
-    version = "1.4.0";
+    version = "1.6.0";
     src = fetchurl {
-      url = "https://dl.fastmailcdn.com/desktop/production/linux/arm64/com.fastmail.Fastmail-1.4.0-arm64.AppImage";
-      hash = "sha512-sw55AwedyijKTXWAAAaSi6sgGMGK0uF4nPtQRacp9VG5EwlC+0wedyO4ax2cWxhsVUSXnk9ngN4mkraSd07vag==";
+      url = "https://dl.fastmailcdn.com/desktop/production/linux/arm64/com.fastmail.Fastmail-1.6.0-arm64.AppImage";
+      hash = "sha512-xc18k7doNUUy1fGEIiH5H0T2D2ws4v9LnEsSTjTnPmO5GV1JNo7dqEfVKg5wxocaWuIjOHXvFaiALKoKbY8GVw==";
     };
   };
   x86_64-linux = {
-    version = "1.4.0";
+    version = "1.6.0";
     src = fetchurl {
-      url = "https://dl.fastmailcdn.com/desktop/production/linux/x64/com.fastmail.Fastmail-1.4.0.AppImage";
-      hash = "sha512-0hNTRFNAnnLPq19isnaoVlXNl6za4Z5o6yh9ovU564JBMyAjsDNHk8h+2zArSSpydaUky6tIgAUsOhhWrIRtcg==";
+      url = "https://dl.fastmailcdn.com/desktop/production/linux/x64/com.fastmail.Fastmail-1.6.0.AppImage";
+      hash = "sha512-jTksxRp9Sk122U3VSiy9TxlJ0ei4GkOs1JmkPgEHTJMExomdyadr2/SdcGvfDP/pk+o6SbyCtvfq0DB1W0gBfg==";
     };
   };
 }
