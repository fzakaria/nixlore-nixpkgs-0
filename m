From: "Ivan Malison" <IvanMalison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] element-desktop: set Electron window class
Date: Sun, 24 May 2026 04:47:13 +0000
Message-ID: <523537.patch.cfd16c8c8a7e@nixpkgs.nixlore.dev>
In-Reply-To: <523537@nixpkgs.nixlore.dev>
References: <523537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523537/commits/cfd16c8c8a7e418b7d01d58ab0dae93bf12bab07
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/element-desktop/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
index c4e70b9ab233..8f1b0e44bd92 100644
--- a/pkgs/by-name/el/element-desktop/package.nix
+++ b/pkgs/by-name/el/element-desktop/package.nix
@@ -139,6 +139,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     # executable wrapper
     makeWrapper '${lib.getExe electron}' "$out/bin/element-desktop" \
+      --add-flags --class=Element \
       --add-flags "$out/share/element/app.asar" \
       --set LD_PRELOAD ${sqlcipher}/lib/libsqlcipher.so \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
