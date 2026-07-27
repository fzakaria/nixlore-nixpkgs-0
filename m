From: "Rasmus Enevoldsen" <rasmus@enev.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] nixos/programs/piper-tts: init with nixos test
Date: Mon, 27 Jul 2026 15:40:49 +0000
Message-ID: <546341.patch.740e80dc94a8@nixpkgs.nixlore.dev>
In-Reply-To: <546341@nixpkgs.nixlore.dev>
References: <546341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546341/commits/740e80dc94a806263fa9e5bf9587b4a557f391fa
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Sonnet 5 Medium
---
 nixos/modules/module-list.nix        |  1 +
 nixos/modules/programs/piper-tts.nix | 76 ++++++++++++++++++++++++++++
 nixos/tests/all-tests.nix            |  1 +
 nixos/tests/piper-tts.nix            | 51 +++++++++++++++++++
 4 files changed, 129 insertions(+)
 create mode 100644 nixos/modules/programs/piper-tts.nix
 create mode 100644 nixos/tests/piper-tts.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index dc9570ad2288..df23a29b9d91 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -299,6 +299,7 @@
   ./programs/partition-manager.nix
   ./programs/passless.nix
   ./programs/pay-respects.nix
+  ./programs/piper-tts.nix
   ./programs/plotinus.nix
   ./programs/pmount.nix
   ./programs/projecteur.nix
diff --git a/nixos/modules/programs/piper-tts.nix b/nixos/modules/programs/piper-tts.nix
new file mode 100644
index 000000000000..b4bb60d480cd
--- /dev/null
+++ b/nixos/modules/programs/piper-tts.nix
@@ -0,0 +1,76 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib)
+    literalExpression
+    mkIf
+    mkOption
+    types
+    ;
+
+  cfg = config.programs.piper-tts;
+
+in
+{
+  options = {
+    programs.piper-tts = {
+      enable = lib.mkEnableOption "Piper TTS";
+
+      package = lib.mkPackageOption pkgs "piper-tts" { };
+
+      voices = mkOption {
+        default = _voices: [ ];
+        type = types.functionTo (types.listOf types.package);
+        defaultText = literalExpression "voices: [ ]";
+        example = literalExpression "voices: with voices; [ en_US-amy-low cy_GB-bu_tts-medium ]";
+        description = ''
+          Voices available to Piper TTS.
+        '';
+      };
+
+      enableFfplay = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          Enable support for Piper TTS to speak directly in the terminal
+          using FFmpeg's ffplay.
+        '';
+      };
+
+      finalPackage = mkOption {
+        type = types.package;
+        visible = false;
+        readOnly = true;
+        description = ''
+          The Piper TTS package including any overrides and voices.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    programs.piper-tts.finalPackage =
+      let
+        allVoices = voices: cfg.voices voices;
+      in
+      (cfg.package.override {
+        withFfplay = cfg.enableFfplay;
+        # Alignment data is only surfaced via the Python API or HTTP server,
+        # neither of which this module exposes.
+        withAlignment = false;
+        # Training is a build-time dev workflow, not a TTS runtime feature.
+        withTrain = false;
+      }).withVoices
+        allVoices;
+
+    environment.systemPackages = [ cfg.finalPackage ];
+  };
+
+  meta = {
+    maintainers = with lib.maintainers; [ WiredMic ];
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 58f8a3fe71a4..62df37be5224 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1373,6 +1373,7 @@ in
   pict-rs = runTest ./pict-rs.nix;
   pihole-ftl = import ./pihole-ftl { inherit runTest; };
   pinnwand = runTest ./pinnwand.nix;
+  piper-tts = runTest ./piper-tts.nix;
   pixelfed = import ./web-apps/pixelfed { inherit runTestOn; };
   plantuml-server = runTest ./plantuml-server.nix;
   plasma6 = runTest ./plasma6.nix;
diff --git a/nixos/tests/piper-tts.nix b/nixos/tests/piper-tts.nix
new file mode 100644
index 000000000000..d9296c9ae06c
--- /dev/null
+++ b/nixos/tests/piper-tts.nix
@@ -0,0 +1,51 @@
+{
+  ...
+}:
+{
+  name = "piper-tts";
+
+  nodes.machine =
+    { config, pkgs, ... }:
+    {
+      virtualisation.memorySize = 3072;
+      virtualisation.cores = 2;
+
+      programs.piper-tts = {
+        enable = true;
+        voices = (
+          v: with v; [
+            en_US-amy-low
+            zh_CN-xiao_ya-medium
+          ]
+        );
+      };
+
+      users.users.machine = {
+        isNormalUser = true;
+        linger = true;
+        password = "machine";
+      };
+    };
+
+  testScript = { nodes, ... }: ''
+    machine.start()
+    machine.wait_for_unit("multi-user.target")
+
+    # Test local audio synthesize
+    machine.succeed("command -v piper")
+
+    machine.succeed(
+        "local_english=$(mktemp) && "
+        "time echo 'This is a test sentence.' | piper -m en_US-amy-low -f \"$local_english\" && "
+        "size=$(stat -c%s \"$local_english\") && "
+        "test \"$size\" -gt 44"
+    )
+
+    machine.succeed(
+        "local_chinese=$(mktemp) && "
+        "time echo '你好，世界。' | piper -m zh_CN-xiao_ya-medium -f \"$local_chinese\" && "
+        "size=$(stat -c%s \"$local_chinese\") && "
+        "test \"$size\" -gt 44"
+    )
+  '';
+}
