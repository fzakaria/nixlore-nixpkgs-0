From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] nixos/music-assistant: fix spotify-connect missing librespot in PATH
Date: Fri, 27 Mar 2026 03:07:53 +0000
Message-ID: <503933.patch.a783b32e0738@nixpkgs.nixlore.dev>
In-Reply-To: <503933@nixpkgs.nixlore.dev>
References: <503933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503933/commits/a783b32e07384675d9f485c257f3d0f159606b4a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/music-assistant.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
index 7728100dea27..c0aaacc756b6 100644
--- a/nixos/modules/services/audio/music-assistant.nix
+++ b/nixos/modules/services/audio/music-assistant.nix
@@ -131,7 +131,7 @@ in
         ++ lib.optionals (lib.elem "airplay_receiver" cfg.providers) [
           shairport-sync
         ]
-        ++ lib.optionals (lib.elem "spotify" cfg.providers) [
+        ++ lib.optionals (lib.elem "spotify" cfg.providers || lib.elem "spotify_connect" cfg.providers) [
           librespot-ma
         ]
         ++ lib.optionals (lib.elem "snapcast" cfg.providers) [
