From: "Rasmus Enevoldsen" <rasmus@enev.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] nixos/sevices/festival.nix: init
Date: Sat, 27 Jun 2026 18:36:02 +0000
Message-ID: <536089.patch.112d624a4978@nixpkgs.nixlore.dev>
In-Reply-To: <536089@nixpkgs.nixlore.dev>
References: <536089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536089/commits/112d624a49786b0b1d2b5d246c793e1fda947b4f
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test all options in services.festival exept for
- services.festival.openFirewll
- heap

Testing the Heap at a maximum value takes more RAM then what the VM has.
It has been tested locally.

Assisted-by: Claude Sonnet 4.6 Low
---
 nixos/modules/module-list.nix             |   1 +
 nixos/modules/services/audio/festival.nix | 155 ++++++++++++++++++++++
 nixos/tests/all-tests.nix                 |   1 +
 nixos/tests/festival.nix                  |  84 ++++++++++++
 4 files changed, 241 insertions(+)
 create mode 100644 nixos/modules/services/audio/festival.nix
 create mode 100644 nixos/tests/festival.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 00f4022d198d..839974008650 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -436,6 +436,7 @@
   ./services/amqp/activemq/default.nix
   ./services/amqp/rabbitmq.nix
   ./services/audio/alsa.nix
+  ./services/audio/festival.nix
   ./services/audio/gmediarender.nix
   ./services/audio/gonic.nix
   ./services/audio/goxlr-utility.nix
diff --git a/nixos/modules/services/audio/festival.nix b/nixos/modules/services/audio/festival.nix
new file mode 100644
index 000000000000..a094353811f8
--- /dev/null
+++ b/nixos/modules/services/audio/festival.nix
@@ -0,0 +1,155 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib) mkIf mkOption types;
+  cfg = config.services.festival;
+  progCfg = config.programs.festival;
+in
+{
+  options.services.festival = {
+    enable = lib.mkEnableOption "the Festival TTS server";
+
+    package = mkOption {
+      type = types.package;
+      default =
+        if progCfg.enable then
+          progCfg.finalPackage
+        else
+          pkgs.festival.withVoices (
+            voices: with voices; [
+              kal_diphone
+            ]
+          );
+      defaultText = lib.literalExpression ''
+        if config.programs.festival.enable then config.programs.festival.finalPackage
+        else pkgs.festival.withVoices (voices: with voices; [ kal_diphone ])
+      '';
+      description = ''
+        The Festival package to use for the server.
+      '';
+    };
+
+    port = mkOption {
+      type = types.port;
+      default = 1314;
+      description = ''
+        Port for the Festival server to listen on.
+        Sets the `server_port` Scheme variable in `siteinit.scm`.
+      '';
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Whether to open port {option}`services.festival.port` in the firewall.
+
+        ::: {.warning}
+        The Festival server protocol offers no encryption. Before exposing
+        it to a network, configure access control via
+        {option}`services.festival.extraSiteInit` (e.g. `server_access_list`,
+        `server_deny_list`, `server_passwd`).
+        :::
+      '';
+    };
+
+    extraSiteInit = mkOption {
+      type = types.lines;
+      default = "";
+      description = ''
+        Extra Scheme expressions appended to {file}`siteinit.scm` for the server
+        package. Evaluated after the port setting.
+        Useful for access control variables such as `server_access_list`,
+        `server_deny_list`, and `server_passwd`.
+      '';
+    };
+
+    heap = mkOption {
+      type = types.nullOr (types.ints.between 0 67108863);
+      default = null;
+      example = 1000000;
+      description = ''
+        Scheme heap size in Lisp cells (`festival --heap`). Bounded at
+        67108863. Past this, `heap * 32` overflows a signed 32-bit int
+        and crashes Festival.
+      '';
+    };
+
+    finalPackage = mkOption {
+      type = types.package;
+      visible = false;
+      readOnly = true;
+      description = ''
+        The Festival package used by the server, with port and server
+        site-init baked in.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    services.festival.finalPackage =
+      let
+        serverSiteInit =
+          lib.optionalString (cfg.port != 1314) "(set! server_port ${toString cfg.port})\n"
+          + cfg.extraSiteInit;
+      in
+      if serverSiteInit == "" then
+        cfg.package
+      else
+        let
+          oldFestlibdir = "export FESTLIBDIR=\${FESTLIBDIR-'${cfg.package}/lib'}";
+          newFestlibdir = "export FESTLIBDIR=\${FESTLIBDIR-'${lib.placeholder "out"}/lib'}";
+        in
+        pkgs.symlinkJoin {
+          name = "festival-server";
+          paths = [ cfg.package ];
+          meta.mainProgram = "festival";
+          nativeBuildInputs = [ pkgs.makeWrapper ];
+          postBuild = ''
+            source ${pkgs.makeWrapper}/nix-support/setup-hook
+            cp --remove-destination $(realpath $out/lib/siteinit.scm) $out/lib/siteinit.scm
+            chmod u+w $out/lib/siteinit.scm
+            substituteInPlace $out/lib/siteinit.scm \
+              --replace-fail "(provide 'siteinit)" ""
+            cat >> $out/lib/siteinit.scm << 'EOF'
+            ${serverSiteInit}
+            (provide 'siteinit)
+            EOF
+            for bin in $out/bin/*; do
+              if [[ "$(basename "$bin")" != *"-wrapped" ]]; then
+                cp --remove-destination $(realpath "$bin") "$bin"
+                chmod u+w "$bin"
+                substituteInPlace "$bin" \
+                  --replace-fail \
+                    ${pkgs.lib.escapeShellArg oldFestlibdir} \
+                    ${pkgs.lib.escapeShellArg newFestlibdir}
+              fi
+            done
+          '';
+        };
+
+    systemd.user.services.festival = {
+      description = "Festival speech synthesis server";
+      wantedBy = [ "default.target" ];
+      restartTriggers = [ cfg.finalPackage ];
+      serviceConfig = {
+        ExecStart =
+          "${lib.getExe cfg.finalPackage} --server"
+          + lib.optionalString (cfg.heap != null) " --heap ${toString cfg.heap}";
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
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 93de2aeb2ded..2c3a046b26b8 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -579,6 +579,7 @@ in
   fedimintd = runTest ./fedimintd.nix;
   ferm = runTest ./ferm.nix;
   ferretdb = import ./ferretdb.nix { inherit pkgs runTest; };
+  festival = runTest ./festival.nix;
   fider = runTest ./fider.nix;
   filebrowser = runTest ./filebrowser.nix;
   filesystems-overlayfs = runTest ./filesystems-overlayfs.nix;
diff --git a/nixos/tests/festival.nix b/nixos/tests/festival.nix
new file mode 100644
index 000000000000..7a8954cb5072
--- /dev/null
+++ b/nixos/tests/festival.nix
@@ -0,0 +1,84 @@
+{
+  pkgs,
+  self,
+  lib,
+  ...
+}:
+
+# tests:
+# - if the server works
+# - if the port is correct
+# - if extraSiteInit works
+# - if the festival_client can produce audio
+
+let
+  testPort = 6969;
+  testPassword = "testpass";
+in
+{
+  name = "festival-server";
+
+  nodes.machine =
+    { config, pkgs, ... }:
+    {
+      boot.kernelModules = [ "snd-aloop" ];
+
+      programs.festival = {
+        enable = true;
+        defaultVoice = v: v.kal_diphone;
+      };
+
+      services.festival = {
+        enable = true;
+        port = testPort;
+        extraSiteInit = ''(set! server_passwd "${toString testPassword}")'';
+      };
+
+      environment.systemPackages = [ pkgs.alsa-utils ];
+
+      users.users.machine = {
+        isNormalUser = true;
+        linger = true;
+        password = "machine";
+      };
+    };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("multi-user.target")
+    machine.wait_for_unit("festival.service", "machine")
+
+    # Port test — note the closing quote was missing before
+    machine.succeed(
+      "su - machine -c 'journalctl --user --no-pager -o cat'"
+      " | grep -qE 'Festival server started on port ${toString testPort}'"
+    )
+
+    # Wrong password attempt
+    machine.execute(
+      "echo 'Festival test.' | festival_client"
+      " --port ${toString testPort} --passwd wrongpass"
+      " --ttw --otype riff --output /tmp/noauth.wav || true"
+    )
+
+    # Server should have logged a rejection
+    machine.succeed(
+      "su - machine -c 'journalctl --user --no-pager -o cat'"
+      " | grep -q 'rejected'"
+    )
+
+    # Festival Client test
+    machine.succeed(
+      "echo 'Festival test. Festival test.' | festival_client"
+      " --port ${toString testPort} --passwd ${toString testPassword}"
+      " --ttw --otype riff --output /tmp/tts-out.wav"
+    )
+    size = int(machine.succeed("stat -c %s /tmp/tts-out.wav").strip())
+    assert size > 10000, f"Festival WAV too small: {size} bytes"
+
+    machine.fail(
+      "su - machine -c 'journalctl --user --no-pager -o cat'"
+      " | grep -qE 'command not found|Cannot load wavefile|SIOD ERROR'"
+    )
+  '';
+}
