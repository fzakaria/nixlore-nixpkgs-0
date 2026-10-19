From: "slabity" <nixpkgs@slabity.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] joplin-desktop: Add libnotify support
Date: Mon, 19 Oct 2026 19:33:21 +0000
Message-ID: <576082.patch.cffea1a3bc58@nixpkgs.nixlore.dev>
In-Reply-To: <576082@nixpkgs.nixlore.dev>
References: <576082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576082/commits/cffea1a3bc5841eebe2541f3029e4833dd56ba53
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d346281183cbff2f332f5d7adb1bec6645dfa824)
---
 pkgs/by-name/jo/joplin-desktop/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/jo/joplin-desktop/package.nix b/pkgs/by-name/jo/joplin-desktop/package.nix
index 444eecdda5cf..373ff8ac9261 100644
--- a/pkgs/by-name/jo/joplin-desktop/package.nix
+++ b/pkgs/by-name/jo/joplin-desktop/package.nix
@@ -18,6 +18,7 @@
   buildPackages,
   callPackage,
   libGL,
+  libnotify,
   clang_20,
   jq,
   glib,
@@ -72,6 +73,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libGL
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libnotify
   ];
 
   nativeBuildInputs = [
@@ -191,7 +195,13 @@ stdenv.mkDerivation (finalAttrs: {
       done
 
       makeWrapper "$outdir"/joplin $out/bin/joplin-desktop \
-        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libGL ]}" \
+        --prefix LD_LIBRARY_PATH : "${
+          lib.makeLibraryPath [
+            libGL
+            libnotify
+          ]
+        }" \
+        --prefix PATH : "${lib.makeBinPath [ libnotify ]}" \
         --prefix XDG_DATA_DIRS : "${glib.getSchemaDataDirPath gsettings-desktop-schemas}" \
         --add-flags "--no-sandbox" \
         --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--enable-wayland-ime --ozone-platform=wayland --enable-features=WaylandWindowDecorations}}" \
