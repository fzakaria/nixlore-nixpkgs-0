From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/music-assistant: document that openFirewall might open A LOT of ports
Date: Fri, 10 Jul 2026 17:55:58 +0000
Message-ID: <540462.patch.2cb360de2322@nixpkgs.nixlore.dev>
In-Reply-To: <540462@nixpkgs.nixlore.dev>
References: <540462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540462/commits/2cb360de23222548a561235d0fece0b7a9e0cfbd
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/music-assistant.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
index 071fe24f6476..2855bffdac80 100644
--- a/nixos/modules/services/audio/music-assistant.nix
+++ b/nixos/modules/services/audio/music-assistant.nix
@@ -57,7 +57,11 @@ in
       default = false;
       description = ''
         Whether to open required ports for the configured providers.
-        Currently airplay and sendspin need port to be opened to function.
+        Currently AirPlay, Sendspin, Snapcast, Squeezelite and Spotify Connect need port(s) to be opened to properly function.
+
+        ::: {.note}
+        AirPlay and Spotify Connect must open all random high UDP or TCP ports respectively to function.
+        :::
       '';
     };
 
