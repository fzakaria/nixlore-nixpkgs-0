From: "ThePoultryMan" <theburnrock+git@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] r2modman: fix error while downloading mods
Date: Fri, 04 Dec 2026 22:14:49 +0000
Message-ID: <597692.patch.4108433895a7@nixpkgs.nixlore.dev>
In-Reply-To: <597692@nixpkgs.nixlore.dev>
References: <597692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597692/commits/4108433895a79dedc1515818be54f0d8ce179c3b
X-GitHub-Login: ThePoultryMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
