From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.lomiri-gallery-app: Disable youtubeSupport in used mpv
Date: Sun, 26 Apr 2026 16:49:33 +0000
Message-ID: <513737.patch.c2caafeb1624@nixpkgs.nixlore.dev>
In-Reply-To: <513737@nixpkgs.nixlore.dev>
References: <513737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513737/commits/c2caafeb1624d867c0c471370b084556b49abf16
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm tired of my machines locking up from deno rebuilds and thus preventing me from checking Lomiri PRs...
---
 nixos/tests/lomiri-gallery-app.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/lomiri-gallery-app.nix b/nixos/tests/lomiri-gallery-app.nix
index f0bb00ef35a7..94b6984b9c58 100644
--- a/nixos/tests/lomiri-gallery-app.nix
+++ b/nixos/tests/lomiri-gallery-app.nix
@@ -66,7 +66,11 @@ let
                 with pkgs;
                 [
                   glib # Poke thumbnailer to process media via gdbus
-                  mpv # URI dispatching for video support
+                  # URI dispatching for video support
+                  (mpv.override {
+                    # Not necessary here, and building deno for yt-dlp is too painful on my machines...
+                    youtubeSupport = false;
+                  })
                   xdotool # mouse movement
                 ]
                 ++ (with pkgs.lomiri; [
