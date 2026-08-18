From: "slabity" <nixpkgs@slabity.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] joplin-desktop: Add libnotify support
Date: Tue, 18 Aug 2026 01:50:35 +0000
Message-ID: <553776.patch.d346281183cb@nixpkgs.nixlore.dev>
In-Reply-To: <553776@nixpkgs.nixlore.dev>
References: <553776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553776/commits/d346281183cbff2f332f5d7adb1bec6645dfa824
X-GitHub-Login: Slabity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/joplin-desktop/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/jo/joplin-desktop/package.nix b/pkgs/by-name/jo/joplin-desktop/package.nix
index c1005e35295a..e10c21ccede3 100644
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
@@ -74,6 +75,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libGL
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libnotify
   ];
 
   nativeBuildInputs = [
@@ -193,7 +197,13 @@ stdenv.mkDerivation (finalAttrs: {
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
