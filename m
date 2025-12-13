From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixosTests.lomiri-mediaplayer-app: Fix OCR
Date: Sat, 13 Dec 2025 08:08:55 +0000
Message-ID: <470375.patch.e6d54865864c@nixpkgs.nixlore.dev>
In-Reply-To: <470375@nixpkgs.nixlore.dev>
References: <470375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470375/commits/e6d54865864c0dd6deb428dfa460fb2305f81843
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason, it can't find the video text anymore.

Increase its size, and invert its colours to match so the background matched the auto-added black borders of the player.

(cherry picked from commit 4b65c6834e09f741782d25c567891825be9afa5d)
---
 nixos/tests/lomiri-mediaplayer-app.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/lomiri-mediaplayer-app.nix b/nixos/tests/lomiri-mediaplayer-app.nix
index 0a6cbac41a11..2b47fe39a6cb 100644
--- a/nixos/tests/lomiri-mediaplayer-app.nix
+++ b/nixos/tests/lomiri-mediaplayer-app.nix
@@ -25,7 +25,7 @@ in
               ];
             }
             ''
-              magick -size 600x600 canvas:white -pointsize 20 -fill black -annotate +100+100 '${ocrContent}' output.png
+              magick -size 600x600 canvas:black -pointsize 32 -fill white -annotate +100+100 '${ocrContent}' output.png
               ffmpeg -re -loop 1 -i output.png -c:v libvpx -b:v 200K -t 120 $out -loglevel fatal
             '';
         systemPackages = with pkgs.lomiri; [
