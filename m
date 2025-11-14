From: "Jacob Abel" <jacobabel@nullpo.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Siyuan: add xdg-utils to PATH
Date: Fri, 14 Nov 2025 17:19:17 +0000
Message-ID: <461643.patch.5fc1fa110f95@nixpkgs.nixlore.dev>
In-Reply-To: <461643@nixpkgs.nixlore.dev>
References: <461643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461643/commits/5fc1fa110f952f4ff7080ad36d52a670be1b3a70
X-GitHub-Login: OneDeuxTriSeiGo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added xdg-utils to the PATH as the application expects it to be present
and emits the following error when `xdg-settings` is not present in the
PATH.

```
LaunchProcess: failed to execvp:
xdg-settings
```

Signed-off-by: Jacob Abel <jacobabel@nullpo.dev>
---
 pkgs/by-name/si/siyuan/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/si/siyuan/package.nix b/pkgs/by-name/si/siyuan/package.nix
index 869dfbc265ed..1b583dec4a59 100644
--- a/pkgs/by-name/si/siyuan/package.nix
+++ b/pkgs/by-name/si/siyuan/package.nix
@@ -12,6 +12,7 @@
   makeDesktopItem,
   copyDesktopItems,
   nix-update-script,
+  xdg-utils,
 }:
 
 let
@@ -138,6 +139,7 @@ stdenv.mkDerivation (finalAttrs: {
         --add-flags $out/share/siyuan/resources/app \
         --set ELECTRON_FORCE_IS_PACKAGED 1 \
         --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+        --suffix PATH : ${lib.makeBinPath [ xdg-utils ]} \
         --inherit-argv0
 
     install -Dm644 src/assets/icon.svg $out/share/icons/hicolor/scalable/apps/siyuan.svg
