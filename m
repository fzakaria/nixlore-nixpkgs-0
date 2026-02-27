From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/music-assistant: use headless ffmpeg to reduce closure size
Date: Fri, 27 Feb 2026 02:28:20 +0000
Message-ID: <494558.patch.5238e27c7d63@nixpkgs.nixlore.dev>
In-Reply-To: <494558@nixpkgs.nixlore.dev>
References: <494558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494558/commits/5238e27c7d63e2f17c512309a856621d0fde6308
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/music-assistant.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
index 40646f33c572..58a8dad6be99 100644
--- a/nixos/modules/services/audio/music-assistant.nix
+++ b/nixos/modules/services/audio/music-assistant.nix
@@ -95,7 +95,7 @@ in
         ]
         ++ lib.optionals useYTMusic [
           deno
-          ffmpeg
+          ffmpeg-headless
         ];
 
       serviceConfig = {
