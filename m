From: "Richard Palethorpe" <io@richiejp.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/voxinput: init at 1.0.0
Date: Mon, 29 Dec 2025 12:12:22 +0000
Message-ID: <475019.patch.2c8ea428d073@nixpkgs.nixlore.dev>
In-Reply-To: <475019@nixpkgs.nixlore.dev>
References: <475019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475019/commits/2c8ea428d07308d6ac9e32c03bfd2b918d6b8aad
X-GitHub-Login: richiejp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2605.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 .../services/accessibility/voxinput.nix       | 98 +++++++++++++++++++
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/voxinput.nix                      | 47 +++++++++
 5 files changed, 149 insertions(+)
 create mode 100644 nixos/modules/services/accessibility/voxinput.nix
 create mode 100644 nixos/tests/voxinput.nix

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 957f80a7d12b..2423d400081c 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -80,6 +80,8 @@
 
 - [tabbyAPI](https://github.com/theroyallab/tabbyAPI), the official OpenAI compatible API server for Exllama. Available as [services.tabbyapi](#opt-services.tabbyapi.enable).
 
+- [VoxInput](https://github.com/richiejp/VoxInput), turns speech into key presses. Available as [services.voxinput](#opt-services.voxinput.enable).
+
 ## Backward Incompatibilities {#sec-release-26.05-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9201540632cb..807168586376 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -414,6 +414,7 @@
   ./security/wrappers/default.nix
   ./services/accessibility/orca.nix
   ./services/accessibility/speechd.nix
+  ./services/accessibility/voxinput.nix
   ./services/admin/docuum.nix
   ./services/admin/komodo-periphery.nix
   ./services/admin/meshcentral.nix
diff --git a/nixos/modules/services/accessibility/voxinput.nix b/nixos/modules/services/accessibility/voxinput.nix
new file mode 100644
index 000000000000..bc07fc0a9fc1
--- /dev/null
+++ b/nixos/modules/services/accessibility/voxinput.nix
@@ -0,0 +1,98 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.voxinput;
+in
+{
+  options.services.voxinput = {
+    enable = lib.mkEnableOption "VoxInput speech-to-text daemon and voice assistant";
+
+    package = lib.mkPackageOption pkgs "voxinput" { };
+
+    environment = lib.mkOption {
+      default = { };
+      type = lib.types.attrsOf lib.types.str;
+      # When updating the documentation see also https://github.com/richiejp/VoxInput/blob/main/main.go
+      description = ''
+        Environment variables to pass to the VoxInput daemon.
+        `VOXINPUT_*` prefixed variables take precedence over their `OPENAI_*` counterparts.
+
+        API configuration:
+        - `VOXINPUT_BASE_URL` or `OPENAI_BASE_URL`: HTTP API base URL (default: `http://localhost:8080/v1`).
+        - `VOXINPUT_WS_BASE_URL` or `OPENAI_WS_BASE_URL`: WebSocket API base URL (default: `ws://localhost:8080/v1/realtime`).
+
+        Note that you can use LocalAI to run models locally or any OpenAI realtime API compatible service.
+
+        Transcription configuration:
+        - `VOXINPUT_LANG`: Language code for transcription (full string, takes precedence over `LANG`).
+        - `VOXINPUT_TRANSCRIPTION_MODEL`: Transcription model name (default: `whisper-1`).
+        - `VOXINPUT_TRANSCRIPTION_TIMEOUT`: Timeout for transcription requests (default: `30s`).
+        - `VOXINPUT_PROMPT`: Conditioning text for the transcription model.
+
+        Assistant mode configuration:
+        - `VOXINPUT_MODE`: Realtime mode, `transcription` or `assistant` (default: `transcription`).
+        - `VOXINPUT_ASSISTANT_MODEL`: LLM model for assistant mode (default: server default).
+        - `VOXINPUT_ASSISTANT_VOICE`: TTS voice for assistant responses (default: `alloy`).
+        - `VOXINPUT_ASSISTANT_INSTRUCTIONS`: System prompt for the assistant model.
+        - `VOXINPUT_ASSISTANT_ENABLE_DOTOOL`: Enable dotool function in assistant mode, `yes`/`no` (default: `yes`).
+        - `VOXINPUT_ASSISTANT_SCREENSHOT_COMMAND`: Command to capture a screenshot (e.g. `grim /tmp/screenshot.png`).
+        - `VOXINPUT_ASSISTANT_SCREENSHOT_FILE`: Path where the screenshot command saves its file.
+
+        Audio configuration:
+        - `VOXINPUT_INPUT_SAMPLE_RATE`: Audio input sample rate in Hz (default: `24000`).
+        - `VOXINPUT_OUTPUT_SAMPLE_RATE`: Audio output sample rate in Hz (default: `24000`).
+        - `VOXINPUT_CAPTURE_DEVICE`: Audio capture device name (run `voxinput devices` to list).
+
+        UI and output:
+        - `VOXINPUT_SHOW_STATUS`: Show desktop notifications, `yes`/`no` (default: `yes`).
+        - `VOXINPUT_OUTPUT_FILE`: Path to write transcribed text instead of typing via dotool.
+
+        You can also set `VOXINPUT_API_KEY` here if it is not being used for security
+        (e.g. for tracking, preventing accidental requests), otherwise use
+        {option}`services.voxinput.credentialsEnvFile`.
+
+        See <https://github.com/richiejp/VoxInput#usage> for more details.
+      '';
+    };
+
+    credentialsEnvFile = lib.mkOption {
+      default = null;
+      type = lib.types.nullOr lib.types.path;
+      description = ''
+        Path to a file containing the `OPENAI_API_KEY` or `VOXINPUT_API_KEY`; in the format of
+        an EnvironmentFile=, as described by {manpage}`systemd.exec(5)`
+
+        All other environment variables can be set in this way as well.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    services.udev.packages = [ cfg.package ];
+    environment.systemPackages = [ cfg.package ];
+
+    systemd.user.services.voxinput = {
+      description = "VoxInput speech-to-text daemon";
+
+      after = [ "graphical-session.target" ];
+      wantedBy = [ "graphical-session.target" ];
+
+      serviceConfig = {
+        ExecStart = "${lib.getExe cfg.package} listen";
+        RuntimeDirectory = "voxinput";
+        Restart = "on-failure";
+        RestartSec = 5;
+      }
+      // lib.optionalAttrs (cfg.credentialsEnvFile != null) {
+        EnvironmentFile = [ cfg.credentialsEnvFile ];
+      };
+
+      environment = cfg.environment;
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index cd7d3b61325c..7139707979f6 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1740,6 +1740,7 @@ in
   vikunja = runTest ./vikunja.nix;
   virtualbox = handleTestOn [ "x86_64-linux" ] ./virtualbox.nix { };
   vm-variant = handleTest ./vm-variant.nix { };
+  voxinput = runTest ./voxinput.nix;
   vscode-remote-ssh = handleTestOn [ "x86_64-linux" ] ./vscode-remote-ssh.nix { };
   vscodium = import ./vscodium.nix { inherit runTest; };
   vsftpd = runTest ./vsftpd.nix;
diff --git a/nixos/tests/voxinput.nix b/nixos/tests/voxinput.nix
new file mode 100644
index 000000000000..8d23cc68be9f
--- /dev/null
+++ b/nixos/tests/voxinput.nix
@@ -0,0 +1,47 @@
+{ lib, ... }:
+
+{
+  name = "voxinput";
+
+  meta.maintainers = [ lib.maintainers.richiejp ];
+
+  nodes.machine =
+    { config, ... }:
+    {
+      imports = [
+        ./common/user-account.nix
+        # Second module setting environment to test that attrsOf str merges across modules
+        { services.voxinput.environment.VOXINPUT_LANG = "en"; }
+      ];
+
+      services.voxinput.enable = true;
+      services.voxinput.environment = {
+        VOXINPUT_PROMPT = "test_prompt";
+      };
+
+      services.xserver.enable = true;
+      services.xserver.displayManager.lightdm.enable = true;
+      services.xserver.desktopManager.xfce.enable = true;
+      services.displayManager.autoLogin = {
+        enable = true;
+        user = "alice";
+      };
+    };
+
+  testScript =
+    { nodes, ... }:
+    let
+      user = nodes.machine.users.users.alice;
+      bus = "DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/${toString user.uid}/bus";
+    in
+    ''
+      machine.wait_for_x()
+      machine.wait_for_file("${user.home}/.Xauthority")
+      machine.wait_until_succeeds("su - ${user.name} -c '${bus} systemctl --user is-active --quiet voxinput.service'")
+      env = machine.succeed("su - ${user.name} -c '${bus} systemctl --user show voxinput.service -p Environment'")
+      t.assertIn("VOXINPUT_PROMPT=test_prompt", env)
+      t.assertIn("VOXINPUT_LANG=en", env)
+      output = machine.wait_until_succeeds("su - ${user.name} -c 'XDG_RUNTIME_DIR=/run/user/${toString user.uid} ${bus} voxinput status'")
+      t.assertIn("idle", output)
+    '';
+}
