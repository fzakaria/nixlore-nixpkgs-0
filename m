From: "ThePoultryMan" <theburnrock+git@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] r2modman: fix error while downloading mods
Date: Sat, 05 Dec 2026 11:13:48 +0000
Message-ID: <597893.patch.922959197835@nixpkgs.nixlore.dev>
In-Reply-To: <597893@nixpkgs.nixlore.dev>
References: <597893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597893/commits/922959197835ef19107308031239b9e1a3d82fd9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4108433895a79dedc1515818be54f0d8ce179c3b)
---
 pkgs/by-name/r2/r2modman/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/r2/r2modman/package.nix b/pkgs/by-name/r2/r2modman/package.nix
index 3f494ab66942..9fb6efbbb73b 100644
--- a/pkgs/by-name/r2/r2modman/package.nix
+++ b/pkgs/by-name/r2/r2modman/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   copyDesktopItems,
   dart-sass,
-  electron,
+  electron_44,
   fetchFromGitHub,
   fetchPnpmDeps,
   makeDesktopItem,
@@ -92,7 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
       done
     )
 
-    makeWrapper '${lib.getExe electron}' "$out/bin/r2modman" \
+    makeWrapper '${lib.getExe electron_44}' "$out/bin/r2modman" \
       --inherit-argv0 \
       --add-flags "$out/share/r2modman" \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
@@ -129,6 +129,6 @@ stdenv.mkDerivation (finalAttrs: {
       huantian
       hythera
     ];
-    inherit (electron.meta) platforms;
+    inherit (electron_44.meta) platforms;
   };
 })
