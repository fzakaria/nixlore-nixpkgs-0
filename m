From: "Haris" <git@haris.paris>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teams-for-linux: add electron feature flag WebRTCPipeWireCapturer
Date: Mon, 26 Jan 2026 23:40:25 +0000
Message-ID: <484218.patch.47141ad63aa8@nixpkgs.nixlore.dev>
In-Reply-To: <484218@nixpkgs.nixlore.dev>
References: <484218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484218/commits/47141ad63aa8649f681f14f8cfd0fb744ad34ce7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8fbeb6253166e7c941f294678e967e06ece410e9)
---
 pkgs/by-name/te/teams-for-linux/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/teams-for-linux/package.nix b/pkgs/by-name/te/teams-for-linux/package.nix
index 6b9657d642c7..2eed30995304 100644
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
