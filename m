From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Revert "microsoft-edge: fix CJK fonts by default"
Date: Mon, 01 Jun 2026 23:16:09 +0000
Message-ID: <526923.patch.f091769423ff@nixpkgs.nixlore.dev>
In-Reply-To: <526923@nixpkgs.nixlore.dev>
References: <526923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526923/commits/f091769423ff8fc8ce8297921a8f4d1bca7076fa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit cfd2e6fb9cc52b384ed7c7d4bbd367387b547d7b.

(cherry picked from commit d1bb20ce9a557e881559400faf02bed8094d4753)
---
 pkgs/by-name/mi/microsoft-edge/package.nix | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
index 28926c2f28c1..0dd8f3f02fd3 100644
--- a/pkgs/by-name/mi/microsoft-edge/package.nix
+++ b/pkgs/by-name/mi/microsoft-edge/package.nix
@@ -90,12 +90,6 @@
   libsecret,
   # Edge Specific
   libuuid,
-
-  # Fonts (See issue #463615)
-  makeFontsConf,
-  noto-fonts-cjk-sans,
-  noto-fonts-cjk-serif,
-
   # Create a symlink at $out/bin/microsoft-edge-stable
   withSymlink ? true,
 }:
@@ -200,13 +194,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   rpath = lib.makeLibraryPath deps + ":" + lib.makeSearchPathOutput "lib" "lib64" deps;
   binpath = lib.makeBinPath deps;
 
-  fontsConf = makeFontsConf {
-    fontDirectories = [
-      noto-fonts-cjk-sans
-      noto-fonts-cjk-serif
-    ];
-  };
-
   installPhase = ''
     runHook preInstall
 
@@ -254,7 +241,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       --prefix PATH            : "$binpath" \
       --suffix PATH            : "${lib.makeBinPath [ xdg-utils ]}" \
       --prefix XDG_DATA_DIRS   : "$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH:${addDriverRunpath.driverLink}/share" \
-      --set FONTCONFIG_FILE "${finalAttrs.fontsConf}" \
       --set SSL_CERT_FILE "${cacert}/etc/ssl/certs/ca-bundle.crt" \
       --set CHROME_WRAPPER  "microsoft-edge-$dist" \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --wayland-text-input-version=3}}" \
