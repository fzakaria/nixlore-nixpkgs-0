From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/pipewire: add option to restart services when config changes
Date: Thu, 06 Aug 2026 00:17:58 +0000
Message-ID: <549706.patch.dda03fad2dd7@nixpkgs.nixlore.dev>
In-Reply-To: <549706@nixpkgs.nixlore.dev>
References: <549706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549706/commits/dda03fad2dd70312fc96dfb6d5e74ce87b963da8
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/desktops/pipewire/pipewire.nix   | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
index 91d834ceb2c5..468077987cd9 100644
--- a/nixos/modules/services/desktops/pipewire/pipewire.nix
+++ b/nixos/modules/services/desktops/pipewire/pipewire.nix
@@ -174,6 +174,19 @@ in
         '';
       };
 
+      restartOnConfigChange = mkOption {
+        type = bool;
+        default = false;
+        example = true;
+        description = ''
+          Whether to automatically restart PipeWire and PipeWire PulseAudio
+          when configurations change.
+
+          Restarting can cause issues with clients (e.g. it can stop an audio playback),
+          some applications easily recover from it while others will need to be restarted.
+        '';
+      };
+
       extraConfig = {
         pipewire = mkOption {
           type = attrsOf json.type;
@@ -423,6 +436,16 @@ in
     systemd.user.sockets.pipewire.wantedBy = mkIf cfg.socketActivation [ "sockets.target" ];
     systemd.user.sockets.pipewire-pulse.wantedBy = mkIf cfg.socketActivation [ "sockets.target" ];
 
+    # Restart services when configs change
+    systemd.services.pipewire.restartTriggers = mkIf cfg.restartOnConfigChange [ configs ];
+    systemd.user.services.pipewire.restartTriggers = mkIf cfg.restartOnConfigChange [ configs ];
+    systemd.services.pipewire-pulse.restartTriggers = mkIf cfg.restartOnConfigChange [ configs ];
+    systemd.user.services.pipewire-pulse.restartTriggers = mkIf cfg.restartOnConfigChange [ configs ];
+    systemd.services.pipewire.stopIfChanged = mkIf cfg.restartOnConfigChange false;
+    systemd.user.services.pipewire.stopIfChanged = mkIf cfg.restartOnConfigChange false;
+    systemd.services.pipewire-pulse.stopIfChanged = mkIf cfg.restartOnConfigChange false;
+    systemd.user.services.pipewire-pulse.stopIfChanged = mkIf cfg.restartOnConfigChange false;
+
     services.udev.packages = [ cfg.package ];
 
     # If any paths are updated here they must also be updated in the package test.
