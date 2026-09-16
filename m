From: =?utf-8?q?=C3=81lvaro_Navarro?= <a.navarro@um.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caido-desktop: install icon at correct hicolor size
Date: Wed, 16 Sep 2026 08:24:04 +0000
Message-ID: <563812.patch.0b743dcb71e5@nixpkgs.nixlore.dev>
In-Reply-To: <563812@nixpkgs.nixlore.dev>
References: <563812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563812/commits/0b743dcb71e52bcd7630c161e4f7e83b816c48e9
X-GitHub-Login: vendul0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream AppImage ships caido.png as a 256x256 image under
usr/share/icons/hicolor/256x256/apps, but the derivation copied it into
the 512x512 directory. This violates the hicolor icon theme spec and
breaks icon resolution in some desktop environments (e.g. the icon is not
shown in the KDE Plasma taskbar). Copy the whole upstream icon tree
instead.
---
 pkgs/by-name/ca/caido-desktop/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/caido-desktop/package.nix b/pkgs/by-name/ca/caido-desktop/package.nix
index e4b60fd49ea4..3f3742728815 100644
--- a/pkgs/by-name/ca/caido-desktop/package.nix
+++ b/pkgs/by-name/ca/caido-desktop/package.nix
@@ -68,8 +68,7 @@ let
         -t $out/share/applications
       substituteInPlace $out/share/applications/caido.desktop \
         --replace-fail "Exec=AppRun --no-sandbox %U" "Exec=caido-desktop %U"
-      install -m 444 -D ${appimageContents}/caido.png \
-        $out/share/icons/hicolor/512x512/apps/caido.png
+      cp -r ${appimageContents}/usr/share/icons $out/share
       wrapProgram $out/bin/${pname} \
         --set WEBKIT_DISABLE_COMPOSITING_MODE 1 \
         --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
