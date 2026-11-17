From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/music-assistant: open ports for ariacast_receiver
Date: Tue, 17 Nov 2026 01:00:46 +0000
Message-ID: <589267.patch.fdf713bae7c5@nixpkgs.nixlore.dev>
In-Reply-To: <589267@nixpkgs.nixlore.dev>
References: <589267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589267/commits/fdf713bae7c5e269a5c689a6256e3c0b6452791e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/music-assistant.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
index bd94175bad85..2e2393d98f4d 100644
--- a/nixos/modules/services/audio/music-assistant.nix
+++ b/nixos/modules/services/audio/music-assistant.nix
@@ -58,7 +58,7 @@ in
       default = false;
       description = ''
         Whether to open required ports for the configured providers.
-        Currently AirPlay, Sendspin, Snapcast, Squeezelite and Spotify Connect need port(s) to be opened to properly function.
+        Currently AirPlay, AriaCast Receiver, Sendspin, Snapcast, Squeezelite and Spotify Connect need port(s) to be opened to properly function.
 
         ::: {.note}
         AirPlay and Spotify Connect must open all random high UDP or TCP ports respectively to function.
@@ -114,6 +114,8 @@ in
           5000 # AirPlay 1/RAOP
           7000 # AirPlay 2
         ]
+        # https://github.com/AriaCast/AriaCast-Protocol-Spec/blob/main/spec/discovery.md#ports
+        ++ lib.optional (lib.elem "ariacast_receiver" cfg.providers) 12889
         # https://www.music-assistant.io/player-support/sendspin/#connecting-external-sendspin-clients
         ++ lib.optional (lib.elem "sendspin" cfg.providers) 8927
         # https://www.music-assistant.io/player-support/snapcast/#known-issues--notes
@@ -134,10 +136,13 @@ in
             to = 65535;
           }
         ];
-      allowedUDPPorts = lib.optionals (lib.elem "squeezelite" cfg.providers) [
-        # https://lyrion.org/reference/slimproto-protocol/
-        3483 # Slimproto discovery
-      ];
+      allowedUDPPorts =
+        #  https://github.com/AriaCast/AriaCast-Protocol-Spec/blob/main/spec/discovery.md#ports
+        lib.optional (lib.elem "ariacast_receiver" cfg.providers) 12888
+        ++ lib.optionals (lib.elem "squeezelite" cfg.providers) [
+          # https://lyrion.org/reference/slimproto-protocol/
+          3483 # Slimproto discovery
+        ];
       # The information published by Apple 1 seem to not apply to libraop.
       # The closest we could find that represents the port range being used as observed by tcpdump is the ephemeral port range.
       # 1: https://support.apple.com/en-us/103229#:~:text=49152%E2%80%93-,65535,-TCP%2C%20UDP
