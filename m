From: "Ariel Assis" <ariel25621@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/switchlang: init
Date: Sat, 05 Dec 2026 17:47:06 +0000
Message-ID: <598041.patch.624719e05f77@nixpkgs.nixlore.dev>
In-Reply-To: <598041@nixpkgs.nixlore.dev>
References: <598041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598041/commits/624719e05f773aefe6d333f88f076666118ee199
X-GitHub-Login: Bumblebee621
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Google Gemini)
---
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/misc/switchlang.nix    | 283 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/switchlang.nix                    | 119 ++++++++
 pkgs/by-name/sw/switchlang/package.nix        |   6 +-
 6 files changed, 411 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/misc/switchlang.nix
 create mode 100644 nixos/tests/switchlang.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index f5dfe90c7fbb..f9a3240332c7 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -12,6 +12,8 @@
 
 - [Cloud Foundry CLI](https://github.com/cloudfoundry/cli), the command line client for Cloud Foundry, with declarative plugin management. Available as [programs.cloudfoundry-cli](#opt-programs.cloudfoundry-cli.enable).
 
+- [SwitchLang](https://github.com/Bumblebee621/SwitchLang), a real-time English/Hebrew keyboard layout auto-switcher with an isolated Linux input service. Available as [services.switchlang](#opt-services.switchlang.enable).
+
 - [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).
 
 - [RPCS3](https://rpcs3.net), a PlayStation 3 emulator and debugger. Available as [programs.rpcs3](#opt-programs.rpcs3.enable). It also raises the hard `memlock` limit so RPCS3 can lock the 2 GiB it requests on startup.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f94da27e010a..1c0faf94240d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1038,6 +1038,7 @@
   ./services/misc/subsonic.nix
   ./services/misc/sundtek.nix
   ./services/misc/svnserve.nix
+  ./services/misc/switchlang.nix
   ./services/misc/synergy.nix
   ./services/misc/sysprof.nix
   ./services/misc/tabby.nix
diff --git a/nixos/modules/services/misc/switchlang.nix b/nixos/modules/services/misc/switchlang.nix
new file mode 100644
index 000000000000..5b1b9820e0b0
--- /dev/null
+++ b/nixos/modules/services/misc/switchlang.nix
@@ -0,0 +1,283 @@
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+let
+  cfg = config.services.switchlang;
+  useSystemUinput = config.hardware.uinput.enable;
+  uinputRule = lib.optionalString (!useSystemUinput) ''
+    SUBSYSTEM=="misc", KERNEL=="uinput", OWNER:="root", GROUP:="switchlang-input", MODE:="0660", TAG-="uaccess", TAG+="systemd", ENV{SWITCHLANG_PRIVATE}="1", OPTIONS+="static_node=uinput"
+  '';
+  touchpadExceptionRules = lib.concatMapStrings (name: ''
+    ENV{ID_INPUT_TOUCHPAD}=="1", ENV{ID_INPUT_KEYBOARD}!="1", ATTRS{name}=="${name}", TAG+="uaccess", ENV{SWITCHLANG_PRIVATE}="0"
+  '') cfg.extraUaccessTouchpadNames;
+  rules = pkgs.writeTextDir "lib/udev/rules.d/72-switchlang-private.rules" (
+    ''
+      ${uinputRule}SUBSYSTEM!="input", GOTO="switchlang_private_end"
+      KERNEL!="event*", GOTO="switchlang_private_end"
+      ${
+        lib.optionalString (cfg.seat == "seat0") ''ENV{ID_SEAT}!="", ''
+      }ENV{ID_SEAT}!="${cfg.seat}", GOTO="switchlang_private_end"
+      ENV{ID_INPUT_KEYBOARD}=="1", OWNER:="root", GROUP:="switchlang-input", MODE:="0660", TAG-="uaccess", ENV{SWITCHLANG_PRIVATE}="1"
+      ENV{ID_INPUT_MOUSE}=="1", OWNER:="root", GROUP:="switchlang-input", MODE:="0640", TAG-="uaccess", ENV{SWITCHLANG_PRIVATE}="1"
+      ENV{ID_INPUT_TOUCHPAD}=="1", OWNER:="root", GROUP:="switchlang-input", MODE:="0640", TAG-="uaccess", ENV{SWITCHLANG_PRIVATE}="1"
+      ENV{ID_INPUT_TOUCHSCREEN}=="1", OWNER:="root", GROUP:="switchlang-input", MODE:="0640", TAG-="uaccess", ENV{SWITCHLANG_PRIVATE}="1"
+      ENV{ID_INPUT_TABLET}=="1", OWNER:="root", GROUP:="switchlang-input", MODE:="0640", TAG-="uaccess", ENV{SWITCHLANG_PRIVATE}="1"
+      ${touchpadExceptionRules}LABEL="switchlang_private_end"
+    ''
+    + lib.optionalString (cfg.extraUdevRules != "") "${lib.removeSuffix "\n" cfg.extraUdevRules}\n"
+  );
+  socketDir = builtins.dirOf cfg.socketPath;
+  socketComponents = lib.splitString "/" cfg.socketPath;
+  runtimeDirName = lib.removePrefix "/run/" socketDir;
+  validSocketPath =
+    builtins.match "/run/[^[:space:]\"'`\\$%]+" cfg.socketPath != null
+    && !lib.hasSuffix "/" cfg.socketPath
+    && !lib.hasInfix "//" cfg.socketPath
+    && !(builtins.elem "." socketComponents)
+    && !(builtins.elem ".." socketComponents)
+    && lib.hasPrefix "/run/" socketDir
+    && runtimeDirName != ""
+    && !lib.hasPrefix "/" runtimeDirName;
+  validTouchpadName = name: builtins.match "[^\"\\\r\n]+" name != null;
+in
+{
+  options.services.switchlang = {
+    enable = lib.mkEnableOption "SwitchLang keyboard layout auto-switcher with isolated input service (currently targets Hyprland sessions)";
+
+    package = lib.mkPackageOption pkgs "switchlang" { };
+
+    user = lib.mkOption {
+      type = lib.types.strMatching "[a-z_][a-z0-9_-]*";
+      example = "alice";
+      description = "Desktop user allowed to connect to the SwitchLang input service.";
+    };
+
+    seat = lib.mkOption {
+      type = lib.types.strMatching "seat[a-zA-Z0-9_-]+";
+      default = "seat0";
+      description = "Local systemd-logind seat receiving keyboard correction.";
+    };
+
+    autostart = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = "Start the SwitchLang tray application automatically in graphical sessions.";
+    };
+
+    keyboardName = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = if config.services.keyd.enable then "keyd virtual keyboard" else null;
+      defaultText = lib.literalExpression ''if config.services.keyd.enable then "keyd virtual keyboard" else null'';
+      example = "keyd virtual keyboard";
+      description = "Restrict input capture to a single named evdev keyboard device (useful with remappers like keyd).";
+    };
+
+    extraUaccessTouchpadNames = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      example = [ "ASUE120D:00 04F3:31FB Touchpad" ];
+      description = "Touchpad device names that retain uaccess ACLs for user-session gesture tools such as Fusuma.";
+    };
+
+    extraUdevRules = lib.mkOption {
+      type = lib.types.lines;
+      default = "";
+      example = ''
+        SUBSYSTEM=="misc", KERNEL=="uinput", TAG+="systemd"
+      '';
+      description = "Additional udev rules appended to 72-switchlang-private.rules.";
+    };
+
+    socketPath = lib.mkOption {
+      type = lib.types.str;
+      default = "/run/switchlang/control.sock";
+      description = "Unix domain socket path inside a subdirectory of /run/ for tray-to-service communication.";
+    };
+
+    sessionTypes = lib.mkOption {
+      type = lib.types.nonEmptyListOf (
+        lib.types.enum [
+          "wayland"
+          "x11"
+        ]
+      );
+      default = [
+        "wayland"
+      ];
+      description = "Active systemd-logind session types allowed to trigger keyboard correction.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.sessionTypes != [ ];
+        message = "services.switchlang.sessionTypes must not be empty.";
+      }
+      {
+        assertion = validSocketPath;
+        message = "services.switchlang.socketPath must be a normalized file path inside a subdirectory of /run/ (e.g. /run/switchlang/control.sock), without whitespace, quotes, backticks, backslashes, '$', or '%'.";
+      }
+      {
+        assertion = builtins.all validTouchpadName cfg.extraUaccessTouchpadNames;
+        message = "services.switchlang.extraUaccessTouchpadNames entries must be non-empty and must not contain quotes, backslashes, or newlines.";
+      }
+    ];
+
+    environment = {
+      systemPackages = [ cfg.package ];
+      sessionVariables = {
+        SWITCHLANG_AUTOSTART_MANAGED = if cfg.autostart then "1" else "0";
+        SWITCHLANG_SERVICE_SOCKET = cfg.socketPath;
+      };
+    };
+
+    boot.kernelModules = [ "uinput" ];
+    services.udev.packages = [ rules ];
+
+    users = {
+      groups = {
+        switchlang = { };
+        switchlang-input = { };
+        switchlang-client.members = [ cfg.user ];
+      };
+      users.switchlang = {
+        isSystemUser = true;
+        group = "switchlang";
+        description = "SwitchLang restricted input service";
+        extraGroups = [ "switchlang-input" ] ++ lib.optional useSystemUinput "uinput";
+      };
+    };
+
+    systemd = {
+      services = {
+        keyd = lib.mkIf config.services.keyd.enable {
+          after = [ "switchlang-device-permissions.service" ];
+          wants = [ "switchlang-device-permissions.service" ];
+          serviceConfig.SupplementaryGroups = [ "switchlang-input" ];
+        };
+
+        switchlang-device-permissions = {
+          description = "Apply SwitchLang device permissions and revoke obsolete ACLs";
+          after = [ "systemd-udevd.service" ];
+          before = [ "switchlang-input.service" ];
+          requiredBy = [ "switchlang-input.service" ];
+          path = [
+            pkgs.systemd
+            pkgs.coreutils
+            pkgs.acl
+            pkgs.gnugrep
+          ];
+          restartTriggers = [ rules ];
+          serviceConfig = {
+            Type = "oneshot";
+            RemainAfterExit = true;
+          };
+          script = ''
+            udevadm control --reload
+            udevadm trigger --subsystem-match=input --action=change
+            ${
+              lib.optionalString (
+                !useSystemUinput
+              ) "udevadm trigger --subsystem-match=misc --sysname-match=uinput --action=change\n"
+            }udevadm settle
+            for device in /dev/input/event*${lib.optionalString (!useSystemUinput) " /dev/uinput"}; do
+              [ -e "$device" ] || continue
+              if udevadm info --query=property --name="$device" | grep -q '^SWITCHLANG_PRIVATE=1$'; then
+                setfacl --remove-all "$device" || [ ! -e "$device" ]
+              fi
+            done
+          '';
+        };
+
+        switchlang-input = {
+          description = "SwitchLang restricted input service";
+          wantedBy = [ "multi-user.target" ];
+          requires = [ "switchlang-device-permissions.service" ];
+          after = [
+            "switchlang-device-permissions.service"
+            "systemd-logind.service"
+          ]
+          ++ lib.optional config.services.keyd.enable "keyd.service";
+          environment = lib.optionalAttrs (cfg.keyboardName != null) {
+            SWITCHLANG_LINUX_KEYBOARD_NAME = cfg.keyboardName;
+          };
+          serviceConfig = {
+            User = "switchlang";
+            Group = "switchlang-client";
+            SupplementaryGroups = [ "switchlang-input" ] ++ lib.optional useSystemUinput "uinput";
+            UMask = "0007";
+            ExecStart = utils.escapeSystemdExecArgs [
+              (lib.getExe' cfg.package "switchlang-input-service")
+              "--user"
+              cfg.user
+              "--seat"
+              cfg.seat
+              "--socket"
+              cfg.socketPath
+              "--session-types"
+              (lib.concatStringsSep "," cfg.sessionTypes)
+            ];
+            Restart = "on-failure";
+            RestartSec = 2;
+            KillMode = "control-group";
+            TimeoutStopSec = 5;
+            LimitCORE = 0;
+            NoNewPrivileges = true;
+            CapabilityBoundingSet = "";
+            ProtectSystem = "strict";
+            ProtectHome = true;
+            PrivateTmp = true;
+            RestrictAddressFamilies = [ "AF_UNIX" ];
+            IPAddressDeny = "any";
+            RestrictSUIDSGID = true;
+            RestrictNamespaces = true;
+            LockPersonality = true;
+            ProtectKernelTunables = true;
+            ProtectKernelModules = true;
+            ProtectKernelLogs = true;
+            ProtectClock = true;
+            ProtectHostname = true;
+            ProtectControlGroups = true;
+            SystemCallArchitectures = "native";
+            DevicePolicy = "closed";
+            DeviceAllow = [
+              "char-input rw"
+              "/dev/uinput rw"
+            ];
+          }
+          // lib.optionalAttrs validSocketPath {
+            RuntimeDirectory = runtimeDirName;
+            RuntimeDirectoryMode = "0750";
+          };
+        };
+      };
+
+      user.services.switchlang = lib.mkIf cfg.autostart {
+        description = "SwitchLang keyboard layout auto-switcher";
+        partOf = [ "graphical-session.target" ];
+        after = [ "graphical-session.target" ];
+        wantedBy = [ "graphical-session.target" ];
+        unitConfig = {
+          ConditionUser = cfg.user;
+          ConditionEnvironment = "HYPRLAND_INSTANCE_SIGNATURE";
+        };
+        environment = {
+          SWITCHLANG_AUTOSTART_MANAGED = "1";
+          SWITCHLANG_SERVICE_SOCKET = cfg.socketPath;
+        };
+        serviceConfig = {
+          ExecStart = lib.getExe cfg.package;
+          Restart = "on-failure";
+          RestartSec = 3;
+        };
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ Bumblebee621 ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index bc3348b0be30..0ba9adec71b2 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1778,6 +1778,7 @@ in
   swapspace = handleTestOn [ "aarch64-linux" "x86_64-linux" ] ./swapspace.nix { };
   sway = runTest ./sway.nix;
   swayfx = runTest ./swayfx.nix;
+  switchlang = runTest ./switchlang.nix;
   switchTest = runTest {
     imports = [ ./switch-test.nix ];
     _module.args.part = "services";
diff --git a/nixos/tests/switchlang.nix b/nixos/tests/switchlang.nix
new file mode 100644
index 000000000000..1d418cb7f793
--- /dev/null
+++ b/nixos/tests/switchlang.nix
@@ -0,0 +1,119 @@
+{ lib, pkgs, ... }:
+let
+  socketClient = pkgs.writers.writePython3 "switchlang-socket-client" { } ''
+    import json
+    import socket
+    import sys
+
+    sock_path = sys.argv[1]
+    with socket.socket(socket.AF_UNIX, socket.SOCK_STREAM) as conn:
+        conn.settimeout(5.0)
+        conn.connect(sock_path)
+        msg = {"version": 1, "op": "update", "context": None}
+        payload = json.dumps(msg) + "\n"
+        conn.sendall(payload.encode("utf-8"))
+        with conn.makefile("rb") as reader:
+            line = reader.readline(65536)
+    response = json.loads(line.decode("utf-8"))
+    print(json.dumps(response))
+  '';
+in
+{
+  name = "switchlang";
+
+  meta.maintainers = with lib.maintainers; [ Bumblebee621 ];
+
+  nodes = {
+    machine = {
+      users.users = {
+        alice.isNormalUser = true;
+        bob.isNormalUser = true;
+      };
+
+      services.switchlang = {
+        enable = true;
+        user = "alice";
+      };
+    };
+
+    keyd = {
+      users.users.alice.isNormalUser = true;
+
+      services.keyd = {
+        enable = true;
+        keyboards.default.ids = [
+          "*"
+          "-5357:4c47"
+        ];
+      };
+
+      services.switchlang = {
+        enable = true;
+        user = "alice";
+      };
+    };
+  };
+
+  testScript = ''
+    import json
+
+    start_all()
+
+    with subtest("standalone switchlang service startup and isolation"):
+        machine.wait_for_unit("switchlang-device-permissions.service")
+        machine.wait_for_unit("switchlang-input.service")
+        machine.wait_for_file("/run/switchlang/control.sock")
+
+        stat_out = machine.succeed("stat -c '%U:%G %a' /run/switchlang/control.sock").strip()
+        assert stat_out == "switchlang:switchlang-client 660", f"unexpected socket stat: {stat_out}"
+
+        alice_groups = set(machine.succeed("id -nG alice").split())
+        assert "switchlang-client" in alice_groups, f"alice missing switchlang-client: {alice_groups}"
+        assert "input" not in alice_groups, f"alice should not be in input: {alice_groups}"
+        assert "switchlang-input" not in alice_groups, f"alice should not be in switchlang-input: {alice_groups}"
+
+        svc_groups = set(machine.succeed("id -nG switchlang").split())
+        assert "switchlang-input" in svc_groups, f"switchlang missing switchlang-input: {svc_groups}"
+
+        bob_groups = set(machine.succeed("id -nG bob").split())
+        assert "switchlang-client" not in bob_groups, f"bob should not be in switchlang-client: {bob_groups}"
+
+        # Unauthorized user must be denied access to the control socket
+        machine.fail("su -s /bin/sh bob -c '${socketClient} /run/switchlang/control.sock'")
+
+        # Authorized user gets a valid inactive_session protocol response
+        raw_reply = machine.succeed("su -s /bin/sh alice -c '${socketClient} /run/switchlang/control.sock'")
+        reply = json.loads(raw_reply)
+        assert reply["status"] == "inactive_session", f"unexpected status: {reply}"
+        assert reply["active"] is False, f"expected inactive without graphical session: {reply}"
+
+        # User service unit and session environment variables
+        user_unit = machine.succeed("cat /etc/systemd/user/switchlang.service")
+        assert "ConditionUser=alice" in user_unit, f"missing ConditionUser: {user_unit}"
+        assert "ConditionEnvironment=HYPRLAND_INSTANCE_SIGNATURE" in user_unit, f"missing Hyprland condition: {user_unit}"
+        env_out = machine.succeed("su - alice -c 'printf \"%s|%s\" \"$SWITCHLANG_SERVICE_SOCKET\" \"$SWITCHLANG_AUTOSTART_MANAGED\"'")
+        assert env_out == "/run/switchlang/control.sock|1", f"unexpected session env: {env_out}"
+
+    with subtest("composability with services.keyd and hardware.uinput"):
+        keyd.wait_for_unit("switchlang-device-permissions.service")
+        keyd.wait_for_unit("keyd.service")
+        keyd.wait_for_unit("switchlang-input.service")
+        keyd.wait_for_file("/run/switchlang/control.sock")
+
+        svc_groups = set(keyd.succeed("id -nG switchlang").split())
+        assert "switchlang-input" in svc_groups, f"switchlang missing switchlang-input: {svc_groups}"
+        assert "uinput" in svc_groups, f"switchlang missing uinput with hardware.uinput enabled: {svc_groups}"
+
+        keyd_groups = set(
+            keyd.succeed("systemctl show -p SupplementaryGroups --value keyd.service").split()
+        )
+        assert {"input", "uinput", "switchlang-input"}.issubset(keyd_groups), (
+            f"keyd SupplementaryGroups clobbered: {keyd_groups}"
+        )
+
+        svc_env = keyd.succeed("systemctl show -p Environment --value switchlang-input.service")
+        assert "SWITCHLANG_LINUX_KEYBOARD_NAME=keyd virtual keyboard" in svc_env, (
+            f"missing auto keyboardName for keyd: {svc_env}"
+        )
+  '';
+}
diff --git a/pkgs/by-name/sw/switchlang/package.nix b/pkgs/by-name/sw/switchlang/package.nix
index 26c507c42026..0399bded9148 100644
--- a/pkgs/by-name/sw/switchlang/package.nix
+++ b/pkgs/by-name/sw/switchlang/package.nix
@@ -11,6 +11,7 @@
   libx11,
   setxkbmap,
   nix-update-script,
+  nixosTests,
 }:
 let
   runtimePackages = ps: [
@@ -116,7 +117,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstallCheck
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    tests.nixos = nixosTests.switchlang;
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "Real-time English/Hebrew keyboard layout auto-switcher";
