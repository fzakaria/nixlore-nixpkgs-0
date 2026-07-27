From: "Rasmus Enevoldsen" <rasmus@enev.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] nixos/services/piper-tts: init with nixos test
Date: Mon, 27 Jul 2026 15:40:51 +0000
Message-ID: <546341.patch.12f093a0a2d0@nixpkgs.nixlore.dev>
In-Reply-To: <546341@nixpkgs.nixlore.dev>
References: <546341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546341/commits/12f093a0a2d0bd8ade7dd2c6991ac5c110d5e1bd
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix              |   1 +
 nixos/modules/services/audio/piper-tts.nix | 128 +++++++++++++++++++++
 nixos/tests/piper-tts.nix                  |  56 ++++++++-
 3 files changed, 179 insertions(+), 6 deletions(-)
 create mode 100644 nixos/modules/services/audio/piper-tts.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index df23a29b9d91..26719b591759 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -454,6 +454,7 @@
   ./services/audio/mympd.nix
   ./services/audio/navidrome.nix
   ./services/audio/networkaudiod.nix
+  ./services/audio/piper-tts.nix
   ./services/audio/pulseaudio.nix
   ./services/audio/roon-bridge.nix
   ./services/audio/roon-server.nix
diff --git a/nixos/modules/services/audio/piper-tts.nix b/nixos/modules/services/audio/piper-tts.nix
new file mode 100644
index 000000000000..14bbb9bb0374
--- /dev/null
+++ b/nixos/modules/services/audio/piper-tts.nix
@@ -0,0 +1,128 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib) mkIf mkOption types;
+  cfg = config.services.piper-tts;
+  progCfg = config.programs.piper-tts;
+in
+{
+  options.services.piper-tts = {
+    enable = lib.mkEnableOption "the Piper TTS server";
+
+    package = lib.mkPackageOption pkgs "piper-tts" { };
+
+    voices = mkOption {
+      type = types.functionTo (types.listOf types.package);
+      default = progCfg.voices or (voices: with voices; [ en_US-amy-low ]);
+      defaultText = lib.literalExpression ''
+        if config.programs.piper-tts.enable
+        then config.programs.piper-tts.voices
+        else voices: with voices; [ en_US-amy-low ]
+      '';
+      description = ''
+        The set of voices available to the Piper TTS server.
+        This option will take the voices from {option}`programs.piper-tts.voices`
+        if {option}`programs.piper-tts` is enabled.
+        However, it can always be overridden.
+      '';
+      example = lib.literalExpression "voices: with voices; [ en_US-amy-medium en_GB-alan-medium ]";
+    };
+
+    defaultVoice = mkOption {
+      type = types.package;
+      default = pkgs.piperTtsVoices.voices.en_US-amy-low;
+      defaultText = lib.literalExpression "pkgs.piperTtsVoices.voices.en_US-amy-low";
+      description = ''
+        The voice used as the server's default (`-m`/`--model`).
+
+        Will alway be available regardless of what
+        {option}`services.piper-tts.voices` is.
+      '';
+      example = lib.literalExpression "pkgs.piperTtsVoices.voices.en_US-amy-medium";
+    };
+
+    host = mkOption {
+      type = types.str;
+      default = "0.0.0.0";
+      description = ''
+        Host address for the Piper TTS server to listen on.
+      '';
+    };
+
+    port = mkOption {
+      type = types.port;
+      default = 5000;
+      description = ''
+        Port for the Piper TTS server to listen on.
+      '';
+    };
+
+    debug = lib.mkOption {
+      type = types.bool;
+      default = false;
+      description = "Enable debug logging for the Piper TTS server.";
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Whether to open port {option}`services.piper-tts.port` in the firewall.
+      '';
+    };
+
+    finalPackage = mkOption {
+      type = types.package;
+      visible = false;
+      readOnly = true;
+      description = ''
+        The Piper TTS package used by the server.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    services.piper-tts.finalPackage =
+      let
+        allVoices = voices: lib.unique (cfg.voices voices ++ [ cfg.defaultVoice ]);
+      in
+      (cfg.package.override {
+        # Training is a build-time dev workflow, not a TTS runtime feature.
+        withTrain = false;
+        withHTTP = true;
+        withAlignment = true;
+        withFfplay = false;
+      }).withVoices
+        allVoices;
+
+    systemd.user.services.piper-tts = {
+      description = "Piper TTS speech synthesis server";
+      wantedBy = [ "default.target" ];
+      restartTriggers = [ cfg.finalPackage ];
+      serviceConfig = {
+        ExecStart = lib.concatStringsSep " " (
+          [
+            "${cfg.finalPackage}/bin/piper-server"
+            "--host ${cfg.host}"
+            "--port ${toString cfg.port}"
+            "-m ${lib.escapeShellArg cfg.defaultVoice.key}"
+          ]
+          ++ lib.optional cfg.debug "--debug"
+        );
+        Restart = "on-failure";
+      };
+    };
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.port ];
+    };
+  };
+
+  meta = {
+    maintainers = with lib.maintainers; [ WiredMic ];
+  };
+}
diff --git a/nixos/tests/piper-tts.nix b/nixos/tests/piper-tts.nix
index d9296c9ae06c..7e750df12f8e 100644
--- a/nixos/tests/piper-tts.nix
+++ b/nixos/tests/piper-tts.nix
@@ -4,12 +4,26 @@
 {
   name = "piper-tts";
 
-  nodes.machine =
+  nodes.server =
     { config, pkgs, ... }:
     {
       virtualisation.memorySize = 3072;
       virtualisation.cores = 2;
 
+      services.piper-tts = {
+        enable = true;
+        host = "0.0.0.0";
+        port = 5000;
+        openFirewall = true;
+        defaultVoice = pkgs.piperTtsVoices.en_US-amy-low;
+        voices = (
+          v: with v; [
+            en_US-amy-low
+            zh_CN-xiao_ya-medium
+          ]
+        );
+      };
+
       programs.piper-tts = {
         enable = true;
         voices = (
@@ -26,22 +40,52 @@
         password = "machine";
       };
     };
+  nodes.client =
+    { config, pkgs, ... }:
+    {
+
+    };
 
   testScript = { nodes, ... }: ''
-    machine.start()
-    machine.wait_for_unit("multi-user.target")
+    server.start()
+    server.wait_for_unit("multi-user.target")
+    server.wait_for_unit("piper-tts.service", "machine")
+
+    client.start()
+    client.wait_for_unit("multi-user.target")
+
+    # Test server audio synthesize
+    # Warm up English
+    print(client.succeed(
+      "server_english=$(mktemp) && "
+      "time curl -s -X POST -H 'Content-Type: application/json' "
+      "-d '{ \"text\": \"This is a test sentence.\", \"voice\": \"en_US-amy-low\" }' "
+      "server:${toString nodes.server.services.piper-tts.port}/synthesize -o \"$server_english\" && "
+      "size=$(stat -c%s \"$server_english\") && "
+      "test \"$size\" -gt 44"
+    ))
+
+    # Warm up Chinese
+    print(client.succeed(
+      "server_chinese=$(mktemp) && "
+      "time curl -s -X POST -H 'Content-Type: application/json' "
+      "-d '{ \"text\": \"你好，世界。\", \"voice\": \"zh_CN-xiao_ya-medium\" }' "
+      "server:${toString nodes.server.services.piper-tts.port}/synthesize -o \"$server_chinese\" && "
+      "size=$(stat -c%s \"$server_chinese\") && "
+      "test \"$size\" -gt 44"
+    ))
 
     # Test local audio synthesize
-    machine.succeed("command -v piper")
+    server.succeed("command -v piper")
 
-    machine.succeed(
+    server.succeed(
         "local_english=$(mktemp) && "
         "time echo 'This is a test sentence.' | piper -m en_US-amy-low -f \"$local_english\" && "
         "size=$(stat -c%s \"$local_english\") && "
         "test \"$size\" -gt 44"
     )
 
-    machine.succeed(
+    server.succeed(
         "local_chinese=$(mktemp) && "
         "time echo '你好，世界。' | piper -m zh_CN-xiao_ya-medium -f \"$local_chinese\" && "
         "size=$(stat -c%s \"$local_chinese\") && "
