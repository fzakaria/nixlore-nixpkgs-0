From: "Antoine Cotten" <hello@acotten.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cider-2: use wrapGAppsHook3 to allow reading gsettings
Date: Fri, 03 Jul 2026 22:11:50 +0000
Message-ID: <538251.patch.6f53ade32d19@nixpkgs.nixlore.dev>
In-Reply-To: <538251@nixpkgs.nixlore.dev>
References: <538251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538251/commits/6f53ade32d19e4c0afe9860000401a3dcaa3b3c0
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cider 4 throws a warning on startup:

  (cider-2:915399): GLib-GIO-CRITICAL **:
  g_settings_schema_source_lookup: assertion 'source != NULL' failed

wrapGAppsHook3[1] solves the problem transparently by prepending
- gtk3 + gsettings-desktop-schemas to XDG_DATA_DIRS
- dconf to GIO_EXTRA_MODULES

[1]: https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-hooks
---
 pkgs/by-name/ci/cider-2/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ci/cider-2/package.nix b/pkgs/by-name/ci/cider-2/package.nix
index c30678890e5a..98146e2bb0c9 100644
--- a/pkgs/by-name/ci/cider-2/package.nix
+++ b/pkgs/by-name/ci/cider-2/package.nix
@@ -5,6 +5,7 @@
   dpkg,
   autoPatchelfHook,
   makeWrapper,
+  wrapGAppsHook3,
 
   # Required dependencies for autoPatchelfHook
   alsa-lib,
@@ -30,6 +31,7 @@ stdenv.mkDerivation rec {
     dpkg
     autoPatchelfHook
     makeWrapper
+    wrapGAppsHook3 # enables GSettings lookup
   ];
 
   buildInputs = [
@@ -56,6 +58,11 @@ stdenv.mkDerivation rec {
 
     chmod +x $out/lib/cider/Cider
 
+    makeWrapper $out/lib/cider/Cider $out/bin/${pname} \
+      --add-flags "\$\{NIXOS_OZONE_WL:+\$\{WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true\}\}" \
+      --add-flags "--no-sandbox --disable-gpu-sandbox" \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libGL ]}"
+
     runHook postInstall
   '';
 
@@ -70,11 +77,6 @@ stdenv.mkDerivation rec {
   '';
 
   postFixup = ''
-    makeWrapper $out/lib/cider/Cider $out/bin/${pname} \
-      --add-flags "\$\{NIXOS_OZONE_WL:+\$\{WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true\}\}" \
-      --add-flags "--no-sandbox --disable-gpu-sandbox" \
-      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libGL ]}"
-
     mv $out/share/applications/cider.desktop $out/share/applications/${pname}.desktop
     substituteInPlace $out/share/applications/${pname}.desktop \
       --replace-warn 'Exec=cider' 'Exec=${pname}' \
