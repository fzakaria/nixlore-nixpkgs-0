From: "Joshua Leivenzon" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slack: Fix Wayland wrapper arguments
Date: Sun, 12 Oct 2025 22:59:11 +0000
Message-ID: <451491.patch.9ae60f8c6678@nixpkgs.nixlore.dev>
In-Reply-To: <451491@nixpkgs.nixlore.dev>
References: <451491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451491/commits/9ae60f8c6678a712d0b79a29cd00c840d8bfc0dc
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A workaround until https://github.com/electron/electron/pull/48301 is incorporated.
---
 pkgs/by-name/sl/slack/linux.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sl/slack/linux.nix b/pkgs/by-name/sl/slack/linux.nix
index 03f6f10b21d0..052134c87a6d 100644
--- a/pkgs/by-name/sl/slack/linux.nix
+++ b/pkgs/by-name/sl/slack/linux.nix
@@ -137,7 +137,7 @@ stdenv.mkDerivation rec {
     makeWrapper $out/lib/slack/slack $out/bin/slack \
       --prefix XDG_DATA_DIRS : $GSETTINGS_SCHEMAS_PATH \
       --suffix PATH : ${lib.makeBinPath [ xdg-utils ]} \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations,WebRTCPipeWireCapturer --enable-wayland-ime=true}}"
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations,WebRTCPipeWireCapturer --enable-wayland-ime=true}}"
 
     # Fix the desktop link
     substituteInPlace $out/share/applications/slack.desktop \
