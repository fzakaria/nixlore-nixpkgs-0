From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/music-assistant: add ports for spotify_connect
Date: Fri, 10 Jul 2026 17:55:55 +0000
Message-ID: <540462.patch.81b45e661495@nixpkgs.nixlore.dev>
In-Reply-To: <540462@nixpkgs.nixlore.dev>
References: <540462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540462/commits/81b45e661495e452009396ef5fa0fafc8f46c14a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/music-assistant.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
index 008ae1bd42ec..4106f0ecb1cd 100644
--- a/nixos/modules/services/audio/music-assistant.nix
+++ b/nixos/modules/services/audio/music-assistant.nix
@@ -114,6 +114,15 @@ in
           9000 # Slimproto JSON-RPC
           9090 # Slimproto CLI
         ];
+      allowedTCPPortRanges =
+        # Music Assistant does not configure the zeroconf_port, so all ephemeral ports are used
+        # https://github.com/devgianlu/go-librespot#example-minimal-zeroconf-configuration
+        lib.optionals (lib.elem "spotify_connect" cfg.providers) [
+          {
+            from = 32768;
+            to = 65535;
+          }
+        ];
       allowedUDPPorts = lib.optionals (lib.elem "squeezelite" cfg.providers) [
         # https://lyrion.org/reference/slimproto-protocol/
         3483 # Slimproto discovery
