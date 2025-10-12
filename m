From: "Ben Merritt" <ben@haradion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix XKB configuration path
Date: Sun, 12 Oct 2025 18:35:25 +0000
Message-ID: <451426.patch.310fa1e82aec@nixpkgs.nixlore.dev>
In-Reply-To: <451426@nixpkgs.nixlore.dev>
References: <451426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451426/commits/310fa1e82aeccec6be59440e1b20f83c0c42b536
X-GitHub-Login: blm768
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/etc/xkb doesn't exist; /etc/X11/xkb does.
---
 pkgs/development/libraries/libxkbcommon/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libxkbcommon/default.nix b/pkgs/development/libraries/libxkbcommon/default.nix
index b4683f673fba..5a013406cbbb 100644
--- a/pkgs/development/libraries/libxkbcommon/default.nix
+++ b/pkgs/development/libraries/libxkbcommon/default.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
 
   mesonFlags = [
     "-Dxkb-config-root=${xkeyboard_config}/etc/X11/xkb"
-    "-Dxkb-config-extra-path=/etc/xkb" # default=$sysconfdir/xkb ($out/etc)
+    "-Dxkb-config-extra-path=/etc/X11/xkb" # default=$sysconfdir/xkb ($out/etc)
     "-Dx-locale-root=${libX11.out}/share/X11/locale"
     "-Denable-wayland=${lib.boolToString withWaylandTools}"
   ];
