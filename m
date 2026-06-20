From: "networkException" <git@nwex.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotify: fix wayland when NIXOS_OZONE_WL is set
Date: Sat, 20 Jun 2026 15:43:51 +0000
Message-ID: <533642.patch.68dafab066c8@nixpkgs.nixlore.dev>
In-Reply-To: <533642@nixpkgs.nixlore.dev>
References: <533642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533642/commits/68dafab066c8d809a5483b25cf7092b4066cbcd2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch adds a runtime fix to the spotify wrapper to
unset DISPLAY when NIXOS_OZONE_WL is set.

See https://wiki.archlinux.org/title/Spotify#Running_under_Wayland
Resolves #531950

(cherry picked from commit 23bb7ee9abc08b69347448e0ff9a4b66d3ded883)
---
 pkgs/by-name/sp/spotify/linux.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/spotify/linux.nix b/pkgs/by-name/sp/spotify/linux.nix
index 692f3b8a7fcf..55695e729a49 100644
--- a/pkgs/by-name/sp/spotify/linux.nix
+++ b/pkgs/by-name/sp/spotify/linux.nix
@@ -240,7 +240,7 @@ stdenv.mkDerivation (finalAttrs: {
       } \
       --prefix LD_LIBRARY_PATH : "$librarypath" \
       --prefix PATH : "${zenity}/bin" \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--enable-features=UseOzonePlatform --ozone-platform=wayland --enable-wayland-ime=true}}"
+      --run 'if [[ "''${NIXOS_OZONE_WL:-default}" == "1" ]]; then unset DISPLAY; fi'
 
     runHook postFixup
   '';
