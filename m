From: "Devin Droddy" <devin@justdeeevin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/steam: add option to isolate game audio for game recording
Date: Wed, 02 Dec 2026 14:53:52 +0000
Message-ID: <596655.patch.2c4c2f48f160@nixpkgs.nixlore.dev>
In-Reply-To: <596655@nixpkgs.nixlore.dev>
References: <596655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596655/commits/2c4c2f48f1602cc6d7d700ccd6ec114f6dd62eef
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steam only natively supports system-wide audio capture for game
recording. Enabling this option will install a WirePlumber script which
automatically detects Steam games and sends only their audio to Steam's
recording node.
---
 nixos/modules/programs/steam.nix | 50 +++++++++++++++++++++++++++++++-
 1 file changed, 49 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
index 7f03504f9ad3..4f6fa4331b88 100644
--- a/nixos/modules/programs/steam.nix
+++ b/nixos/modules/programs/steam.nix
@@ -200,9 +200,49 @@ in
       enable = lib.mkEnableOption "protontricks, a simple wrapper for running Winetricks commands for Proton-enabled games";
       package = lib.mkPackageOption pkgs "protontricks" { };
     };
+
+    gameRecording.isolatedGameAudio = {
+      enable = lib.mkOption {
+        description = ''
+          Whether to isolate game audio in Steam game recordings.
+
+          **This only works when PipeWire is enabled.**
+        '';
+        type = lib.types.bool;
+        default = false;
+      };
+      extraBinaries = lib.mkOption {
+        description = ''
+          Additional binary names to match.
+
+          Games are detected by the script if they run under Wine/Proton or have the `Game` media role (SDL and many native engines do this). If a game's audio isn't being recorded, it likely falls under neither of these categories, and it should be added to this list.
+
+          This option matches against the `application.process.binary` property of WirePlumber audio streams. This command can be used to inspect the property (**while the game is running**):
+          ```bash
+          pw-dump | jq '[.[] | select(
+              (.type == "PipeWire:Interface:Node") and
+              (.info.props["media.class"] == "Stream/Output/Audio")
+            )
+            | {
+                "name": .info.props["application.name"],
+                "binary": .info.props["application.process.binary"]
+            }
+          ]'
+          ```
+        '';
+        type = lib.types.listOf lib.types.str;
+      };
+    };
   };
 
   config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.gameRecording.isolatedGameAudio.enable -> config.services.pipewire.enable;
+        message = "Game audio isolation only works with PipeWire";
+      }
+    ];
+
     hardware.graphics = {
       # this fixes the "glXChooseVisual failed" bug, context: https://github.com/NixOS/nixpkgs/issues/47932
       enable = true;
@@ -218,7 +258,15 @@ in
 
     # enable 32bit pulseaudio/pipewire support if needed
     services.pulseaudio.support32Bit = config.services.pulseaudio.enable;
-    services.pipewire.alsa.support32Bit = config.services.pipewire.alsa.enable;
+    services.pipewire = {
+      alsa.support32Bit = config.services.pipewire.alsa.enable;
+
+      wireplumber.configPackages = lib.mkIf cfg.gameRecording.isolatedGameAudio [
+        (pkgs.steam-game-audio.override (prev: {
+          extraBinaries = prev.extraBinaries ++ cfg.gameRecording.isolatedGameAudio.extraBinaries;
+        }))
+      ];
+    };
 
     hardware.steam-hardware.enable = true;
 
