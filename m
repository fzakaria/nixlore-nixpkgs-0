From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] heroic-unwrapped: install to $out/share
Date: Fri, 02 Oct 2026 22:14:09 +0000
Message-ID: <569601.patch.3c98c82bf742@nixpkgs.nixlore.dev>
In-Reply-To: <569601@nixpkgs.nixlore.dev>
References: <569601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569601/commits/3c98c82bf742d8ada6b7cc49b281ea091c46729e
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/570096
---
 pkgs/by-name/he/heroic-unwrapped/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/he/heroic-unwrapped/package.nix b/pkgs/by-name/he/heroic-unwrapped/package.nix
index e1bec71dc338..813117c84eec 100644
--- a/pkgs/by-name/he/heroic-unwrapped/package.nix
+++ b/pkgs/by-name/he/heroic-unwrapped/package.nix
@@ -86,10 +86,10 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p "$out/opt/heroic"
-    cp -r dist/*-unpacked/resources "$out/opt/heroic"
+    mkdir -p "$out/share/heroic"
+    cp -r dist/*-unpacked/resources "$out/share/heroic"
 
-    bin_dir="$out/opt/heroic/resources/app.asar.unpacked/build/bin"
+    bin_dir="$out/share/heroic/resources/app.asar.unpacked/build/bin"
 
     # Clean up prebuilt binaries
     rm -r "$bin_dir"
@@ -120,7 +120,7 @@ stdenv.mkDerivation (finalAttrs: {
         )
       }" \
       --add-flags --disable-gpu-compositing \
-      --add-flags $out/opt/heroic/resources/app.asar \
+      --add-flags $out/share/heroic/resources/app.asar \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
 
     install -D "flatpak/com.heroicgameslauncher.hgl.desktop" "$out/share/applications/com.heroicgameslauncher.hgl.desktop"
