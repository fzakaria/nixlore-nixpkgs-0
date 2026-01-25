From: "HHR2020" <76608828+HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] joplin-desktop: fix scaling on KDE Plasma(#440567)
Date: Sun, 25 Jan 2026 13:16:10 +0000
Message-ID: <483634.patch.2bd03e1e66e6@nixpkgs.nixlore.dev>
In-Reply-To: <483634@nixpkgs.nixlore.dev>
References: <483634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483634/commits/2bd03e1e66e684e8dc6747b7dc27bd3f87cc4a8e
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solved by adding gsettings-desktop-schemas to wrapper's XDG_DATA_DIRS
---
 pkgs/by-name/jo/joplin-desktop/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/jo/joplin-desktop/package.nix b/pkgs/by-name/jo/joplin-desktop/package.nix
index d35cd511d16a..c0f31bf541f7 100644
--- a/pkgs/by-name/jo/joplin-desktop/package.nix
+++ b/pkgs/by-name/jo/joplin-desktop/package.nix
@@ -20,6 +20,8 @@
   libGL,
   clang_20,
   jq,
+  glib,
+  gsettings-desktop-schemas,
 }:
 
 let
@@ -183,6 +185,7 @@ stdenv.mkDerivation (finalAttrs: {
 
       makeWrapper "$outdir"/joplin $out/bin/joplin-desktop \
         --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libGL ]}" \
+        --prefix XDG_DATA_DIRS : "${glib.getSchemaDataDirPath gsettings-desktop-schemas}" \
         --add-flags "--no-sandbox" \
         --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--enable-wayland-ime --ozone-platform=wayland --enable-features=WaylandWindowDecorations}}" \
         --inherit-argv0
