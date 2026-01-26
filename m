From: "Haris" <git@haris.paris>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] teams-for-linux: add electron feature flag WebRTCPipeWireCapturer
Date: Mon, 26 Jan 2026 23:36:53 +0000
Message-ID: <484215.patch.66b4a53075a8@nixpkgs.nixlore.dev>
In-Reply-To: <484215@nixpkgs.nixlore.dev>
References: <484215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484215/commits/66b4a53075a8bdbdba51ac4c4f122a29257b2346
X-GitHub-Login: HarisDotParis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8fbeb6253166e7c941f294678e967e06ece410e9)
---
 pkgs/by-name/te/teams-for-linux/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/teams-for-linux/package.nix b/pkgs/by-name/te/teams-for-linux/package.nix
index bd0c35f56d59..87336c4e1ec4 100644
--- a/pkgs/by-name/te/teams-for-linux/package.nix
+++ b/pkgs/by-name/te/teams-for-linux/package.nix
@@ -91,7 +91,7 @@ buildNpmPackage rec {
         ]
       } \
       --add-flags "$out/share/teams-for-linux/app.asar" \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations,WebRTCPipeWireCapturer --enable-wayland-ime=true}}"
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     mkdir -p $out/Applications
