From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/music-assistant: open ports for airplay_receiver
Date: Tue, 17 Nov 2026 01:00:47 +0000
Message-ID: <589267.patch.4fe7094f213b@nixpkgs.nixlore.dev>
In-Reply-To: <589267@nixpkgs.nixlore.dev>
References: <589267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589267/commits/4fe7094f213b0c62fe784b3545598a647ef76946
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/audio/music-assistant.nix        | 41 +++++++++++++------
 1 file changed, 29 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
index 2e2393d98f4d..4a72a04ff1b9 100644
--- a/nixos/modules/services/audio/music-assistant.nix
+++ b/nixos/modules/services/audio/music-assistant.nix
@@ -58,7 +58,7 @@ in
       default = false;
       description = ''
         Whether to open required ports for the configured providers.
-        Currently AirPlay, AriaCast Receiver, Sendspin, Snapcast, Squeezelite and Spotify Connect need port(s) to be opened to properly function.
+        Currently AirPlay, AirPlay Receiver, AriaCast Receiver, Sendspin, Snapcast, Squeezelite and Spotify Connect need port(s) to be opened to properly function.
 
         ::: {.note}
         AirPlay and Spotify Connect must open all random high UDP or TCP ports respectively to function.
@@ -128,9 +128,17 @@ in
           9090 # Slimproto CLI
         ];
       allowedTCPPortRanges =
+        # AirPlay2 ports
+        # https://github.com/music-assistant/server/blob/2.11.0b7/music_assistant/providers/airplay_receiver/provider.py#L68-L75
+        lib.optionals (lib.elem "airplay_receiver" cfg.providers) [
+          {
+            from = 7000;
+            to = 7999;
+          }
+        ]
         # Music Assistant does not configure the zeroconf_port, so all ephemeral ports are used
         # https://github.com/devgianlu/go-librespot#example-minimal-zeroconf-configuration
-        lib.optionals (lib.elem "spotify_connect" cfg.providers) [
+        ++ lib.optionals (lib.elem "spotify_connect" cfg.providers) [
           {
             from = 32768;
             to = 65535;
@@ -143,16 +151,25 @@ in
           # https://lyrion.org/reference/slimproto-protocol/
           3483 # Slimproto discovery
         ];
-      # The information published by Apple 1 seem to not apply to libraop.
-      # The closest we could find that represents the port range being used as observed by tcpdump is the ephemeral port range.
-      # 1: https://support.apple.com/en-us/103229#:~:text=49152%E2%80%93-,65535,-TCP%2C%20UDP
-      # 2: https://en.wikipedia.org/wiki/Ephemeral_port#Range
-      allowedUDPPortRanges = lib.mkIf (lib.elem "airplay" cfg.providers) [
-        {
-          from = 32768;
-          to = 65535;
-        }
-      ];
+      allowedUDPPortRanges =
+        # AirPlay1 ports
+        # https://github.com/mikebrady/shairport-sync/blob/5.6.3/scripts/shairport-sync.conf#L44-L45
+        lib.optionals (lib.elem "airplay_receiver" cfg.providers) [
+          {
+            from = 6001;
+            to = 6011;
+          }
+        ]
+        # The information published by Apple 1 seem to not apply to libraop.
+        # The closest we could find that represents the port range being used as observed by tcpdump is the ephemeral port range.
+        # 1: https://support.apple.com/en-us/103229#:~:text=49152%E2%80%93-,65535,-TCP%2C%20UDP
+        # 2: https://en.wikipedia.org/wiki/Ephemeral_port#Range
+        ++ lib.optionals (lib.elem "airplay" cfg.providers) [
+          {
+            from = 32768;
+            to = 65535;
+          }
+        ];
     };
 
     services = {
