From: "Sakurai Momoka" <sakumomo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/tetrd: redesign sandbox and optional resolvconf DNS
Date: Sat, 25 Jul 2026 18:03:26 +0000
Message-ID: <545701.patch.44a50e380edb@nixpkgs.nixlore.dev>
In-Reply-To: <545701@nixpkgs.nixlore.dev>
References: <545701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545701/commits/44a50e380edbdefb0b0147d144ba7faa0ea62f9d
X-GitHub-Login: sakuumomo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace host /etc/resolv.conf takeover with a private resolv file,
optional resolvconf publish (path + debounce timer), and a real chroot
layout for DynamicUser. Confine devices to char-usb_device and TUN,
grant USB via tetrd-usb + uaccess, and keep CAP_DAC_OVERRIDE only on
the lnsock wrapper. Add a NixOS VM test for the service and DNS path.

Assisted-by: Grok 4.5 (xAI)
---
 nixos/modules/services/networking/tetrd.nix | 388 +++++++++++++++-----
 nixos/tests/all-tests.nix                   |   1 +
 nixos/tests/tetrd.nix                       | 133 +++++++
 3 files changed, 426 insertions(+), 96 deletions(-)
 create mode 100644 nixos/tests/tetrd.nix

diff --git a/nixos/modules/services/networking/tetrd.nix b/nixos/modules/services/networking/tetrd.nix
index 18414c92d1dc..6574dbef8431 100644
--- a/nixos/modules/services/networking/tetrd.nix
+++ b/nixos/modules/services/networking/tetrd.nix
@@ -4,109 +4,305 @@
   pkgs,
   ...
 }:
-
 let
   cfg = config.services.tetrd;
+  useResolvconf = config.networking.resolvconf.enable;
+
+  runtimeDir = "/run/tetrd";
+  # Outside the chroot: RootDirectory is read-only, so DNS must live here.
+  resolvDir = "/run/tetrd-dns";
+  privateResolv = "${resolvDir}/resolv.conf";
+  # GUI runs outside the chroot and expects this path.
+  privateResolvState = "${runtimeDir}/resolv.conf.state";
+
+  resolvconfBin = "${config.networking.resolvconf.package}/bin/resolvconf";
+  systemctl = "${config.systemd.package}/bin/systemctl";
+
+  ensureChrootTree = pkgs.writeShellScript "tetrd-ensure-chroot-tree" ''
+    set -euo pipefail
+    rd=${runtimeDir}
+    rvd=${resolvDir}
+    mkdir -p "$rd/run" "$rd/etc" "$rvd"
+
+    # Create only if missing. chmod/chown on every run re-fires path units.
+    ensure() {
+      local f=$1 init=$2 ref=$3 mode=$4
+      [[ -e $f ]] && return 0
+      if [[ -n $init ]]; then
+        printf '%s' "$init" >"$f"
+      else
+        : >"$f"
+      fi
+      [[ -d $ref ]] && chown --reference="$ref" "$f" 2>/dev/null || true
+      chmod "$mode" "$f" 2>/dev/null || true
+    }
+
+    ensure ${privateResolv} "" "$rvd" 660
+    # Empty mountpoint for BindPaths privateResolv → chroot /etc/resolv.conf.
+    ensure "$rd/etc/resolv.conf" "" "$rd" 660
+    ensure ${privateResolvState} "{}" "$rd" 644
+    chown --reference="$rd" "$rd/run" "$rd/etc" 2>/dev/null || true
+  '';
+
+  applyDns = pkgs.writeShellScript "tetrd-apply-dns" ''
+    set -euo pipefail
+    f=${privateResolv}
+    if [[ -s $f ]] && grep -qE '^[[:space:]]*nameserver[[:space:]]+' "$f"; then
+      ${resolvconfBin} -a tetrd -m 0 <"$f"
+    else
+      ${resolvconfBin} -d tetrd 2>/dev/null || true
+    fi
+    [[ -e /etc/resolv.conf ]] || ${resolvconfBin} -u
+  '';
+
+  removeDns = pkgs.writeShellScript "tetrd-remove-dns" ''
+    set -euo pipefail
+    ${resolvconfBin} -d tetrd 2>/dev/null || true
+  '';
+
+  ensureHostResolv = pkgs.writeShellScript "tetrd-ensure-host-resolv" ''
+    set -euo pipefail
+    [[ -e /etc/resolv.conf ]] || ${resolvconfBin} -u
+  '';
+
+  helperSandbox = {
+    PrivateTmp = true;
+    ProtectHome = true;
+    SystemCallArchitectures = "native";
+  };
+
+  oneshot = extra: {
+    startLimitIntervalSec = 0;
+    serviceConfig =
+      helperSandbox
+      // {
+        Type = "oneshot";
+      }
+      // extra;
+  };
+
+  # partOf alone for the debounce timer: requiredBy + RemainAfterElapse=false
+  # would stop tetrd when the timer finishes.
+  partOfTetrd = {
+    partOf = [ "tetrd.service" ];
+  };
+  pathTiedToTetrd = partOfTetrd // {
+    requiredBy = [ "tetrd.service" ];
+  };
 in
 {
   options.services.tetrd = {
-    enable = lib.mkEnableOption "tetrd";
+    # mkEnableOption string only — do not touch pkgs.tetrd (unfree) at eval.
+    enable = lib.mkEnableOption "USB tethering and reverse-tethering";
     package = lib.mkPackageOption pkgs "tetrd" { };
   };
 
-  config = lib.mkIf cfg.enable {
-    environment = {
-      systemPackages = [ cfg.package ];
-      # etc."resolv.conf".source = "/etc/tetrd/resolv.conf"; # Disabled overwriting of resolve.conf since otherwise tetrd disables your dns when its not connected to a device.
-    };
-
-    # Our resolv.conf will override resolvconf's version.
-    networking.resolvconf.enable = false;
-
-    systemd = {
-      tmpfiles.rules = [ "f /etc/tetrd/resolv.conf - - -" ];
-
-      services.tetrd = {
-        description = cfg.package.meta.description;
-        wantedBy = [ "multi-user.target" ];
-
-        serviceConfig = {
-          ExecStart = "${cfg.package}/opt/Tetrd/bin/tetrd";
-          Restart = "always";
-          RuntimeDirectory = "tetrd";
-          RootDirectory = "/run/tetrd";
-          DynamicUser = true;
-          UMask = "006";
-          DeviceAllow = "usb_device";
-          LockPersonality = true;
-          MemoryDenyWriteExecute = true;
-          NoNewPrivileges = true;
-          PrivateMounts = true;
-          PrivateNetwork = lib.mkDefault false;
-          PrivateTmp = true;
-          PrivateUsers = lib.mkDefault false;
-          ProtectClock = lib.mkDefault false;
-          ProtectControlGroups = true;
-          ProtectHome = true;
-          ProtectHostname = true;
-          ProtectKernelLogs = true;
-          ProtectKernelModules = true;
-          ProtectKernelTunables = true;
-          ProtectProc = "invisible";
-          ProtectSystem = "strict";
-          RemoveIPC = true;
-          RestrictAddressFamilies = [
-            "AF_UNIX"
-            "AF_INET"
-            "AF_INET6"
-            "AF_NETLINK"
-          ];
-          RestrictNamespaces = true;
-          RestrictRealtime = true;
-          RestrictSUIDSGID = true;
-          SystemCallArchitectures = "native";
-
-          SystemCallFilter = [
-            "@system-service"
-            "~@aio"
-            "~@chown"
-            "~@clock"
-            "~@cpu-emulation"
-            "~@debug"
-            "~@keyring"
-            "~@memlock"
-            "~@module"
-            "~@mount"
-            "~@obsolete"
-            "~@pkey"
-            "~@raw-io"
-            "~@reboot"
-            "~@swap"
-            "~@sync"
-          ];
-
-          BindReadOnlyPaths = [
-            builtins.storeDir
-            "/etc/ssl"
-            "/etc/static/ssl"
-            "${pkgs.net-tools}/bin/route:/usr/bin/route"
-            "${pkgs.net-tools}/bin/ifconfig:/usr/bin/ifconfig"
-          ];
-
-          BindPaths = [
-            "/etc/tetrd/resolv.conf:/etc/resolv.conf"
-            "/run/tetrd:/run"
-          ];
-
-          CapabilityBoundingSet = [
-            "CAP_NET_ADMIN"
-          ];
-
-          AmbientCapabilities = [
-            "CAP_NET_ADMIN"
-          ];
+  config = lib.mkIf cfg.enable (
+    lib.mkMerge [
+      {
+        environment.systemPackages = [ cfg.package ];
+
+        users.groups.tetrd-usb = { };
+
+        # Daemon needs the group; uaccess keeps desktop seats on USB (adb, etc.).
+        services.udev.extraRules = ''
+          SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", MODE="0660", GROUP="tetrd-usb", TAG+="uaccess"
+        '';
+
+        security.wrappers.tetrd-lnsock = {
+          source = "${cfg.package}/opt/Tetrd/bin/lnsock";
+          owner = "root";
+          group = "root";
+          capabilities = "cap_dac_override+ep";
         };
-      };
-    };
-  };
+
+        systemd = {
+          services = {
+            tetrd-chroot-tree = {
+              description = "Ensure tetrd runtime directories and files";
+              before = [ "tetrd.service" ];
+              requiredBy = [ "tetrd.service" ];
+            }
+            // oneshot {
+              ExecStart = ensureChrootTree;
+              PrivateNetwork = true;
+            };
+
+            tetrd = {
+              description = cfg.package.meta.description;
+              wantedBy = [ "multi-user.target" ];
+              after = [
+                "dbus.service"
+                "network.target"
+                "tetrd-chroot-tree.service"
+              ];
+              requires = [ "tetrd-chroot-tree.service" ];
+
+              serviceConfig = {
+                ExecStartPre = "+${ensureChrootTree}";
+                ExecStart = "${cfg.package}/bin/tetrd-service";
+                Restart = "always";
+                RestartSec = "2s";
+
+                RuntimeDirectory = [
+                  "tetrd"
+                  "tetrd-dns"
+                ];
+                # GUI (not DynamicUser) must traverse here for resolv.conf.state.
+                RuntimeDirectoryMode = "0755";
+                RootDirectory = runtimeDir;
+                StateDirectory = "Tetrd";
+                StateDirectoryMode = "0700";
+                LogsDirectory = "Tetrd";
+                LogsDirectoryMode = "0750";
+
+                DynamicUser = true;
+                SupplementaryGroups = [ "tetrd-usb" ];
+                UMask = "0077";
+
+                CapabilityBoundingSet = [ "CAP_NET_ADMIN" ];
+                AmbientCapabilities = [ "CAP_NET_ADMIN" ];
+
+                # USB device nodes + TUN (tetrd0). Use char-usb_device, not bare usb_device.
+                DevicePolicy = "closed";
+                DeviceAllow = [
+                  "char-usb_device rwm"
+                  "/dev/net/tun rw"
+                ];
+
+                LockPersonality = true;
+                MemoryDenyWriteExecute = true;
+                NoNewPrivileges = true;
+                PrivateIPC = true;
+                PrivateMounts = true;
+                PrivateNetwork = lib.mkDefault false;
+                PrivateTmp = true;
+                PrivateUsers = lib.mkDefault false;
+                ProtectClock = true;
+                ProtectControlGroups = true;
+                ProtectHome = true;
+                ProtectHostname = true;
+                ProtectKernelLogs = true;
+                ProtectKernelModules = true;
+                ProtectKernelTunables = true;
+                ProtectProc = "invisible";
+                # ProcSubset=pid hides /proc/net and breaks phone connect.
+                ProtectSystem = "strict";
+                RemoveIPC = true;
+                RestrictNamespaces = true;
+                RestrictRealtime = true;
+                RestrictSUIDSGID = true;
+                SystemCallArchitectures = "native";
+                SystemCallErrorNumber = "EPERM";
+                KeyringMode = "private";
+
+                RestrictAddressFamilies = [
+                  "AF_UNIX"
+                  "AF_INET"
+                  "AF_INET6"
+                  "AF_NETLINK"
+                ];
+
+                SystemCallFilter = [
+                  "@system-service"
+                  "~@aio"
+                  "~@chown"
+                  "~@clock"
+                  "~@cpu-emulation"
+                  "~@debug"
+                  "~@keyring"
+                  "~@memlock"
+                  "~@module"
+                  "~@mount"
+                  "~@obsolete"
+                  "~@pkey"
+                  "~@raw-io"
+                  "~@reboot"
+                  "~@swap"
+                  "~@sync"
+                ];
+
+                BindReadOnlyPaths = [
+                  builtins.storeDir
+                  "/etc/ssl"
+                  "/etc/static/ssl"
+                  "${pkgs.net-tools}/bin/route:/usr/bin/route"
+                  "${pkgs.net-tools}/bin/ifconfig:/usr/bin/ifconfig"
+                  "${pkgs.dbus}/bin/dbus-launch:/usr/bin/dbus-launch"
+                ];
+
+                BindPaths = [
+                  "${privateResolv}:/etc/resolv.conf"
+                  "${runtimeDir}/run:/run"
+                  # Whole /run/dbus is not a directory tree on NixOS — socket only.
+                  "/run/dbus/system_bus_socket:/run/dbus/system_bus_socket"
+                ];
+              };
+            };
+          };
+
+          # Seeded-file parents only. Watching run/ thrashes on socket traffic.
+          paths.tetrd-chroot-tree = pathTiedToTetrd // {
+            pathConfig = {
+              PathChanged = [
+                runtimeDir
+                "${runtimeDir}/etc"
+                resolvDir
+              ];
+              Unit = "tetrd-chroot-tree.service";
+            };
+          };
+        };
+      }
+
+      (lib.mkIf useResolvconf {
+        systemd = {
+          services = {
+            tetrd-dns-apply = {
+              description = "Push tetrd DNS into resolvconf";
+            }
+            // oneshot { ExecStart = applyDns; };
+
+            # Restart the timer so each resolv write resets the 300ms debounce.
+            tetrd-dns-arm = {
+              description = "Schedule tetrd DNS apply";
+            }
+            // oneshot {
+              ExecStart = "${systemctl} restart tetrd-dns-apply.timer";
+              PrivateNetwork = true;
+              RestrictAddressFamilies = [ "AF_UNIX" ];
+            };
+
+            tetrd-dns = {
+              description = "tetrd resolvconf lifecycle";
+              after = [ "tetrd.service" ];
+              bindsTo = [ "tetrd.service" ];
+              wantedBy = [ "tetrd.service" ];
+            }
+            // oneshot {
+              RemainAfterExit = true;
+              ExecStart = ensureHostResolv;
+              ExecStop = removeDns;
+            };
+          };
+
+          timers.tetrd-dns-apply = partOfTetrd // {
+            timerConfig = {
+              OnActiveSec = "300ms";
+              AccuracySec = "100ms";
+              RemainAfterElapse = false;
+            };
+          };
+
+          # Watch the directory: a file watch dies if resolv.conf is deleted.
+          paths.tetrd-dns = pathTiedToTetrd // {
+            pathConfig = {
+              PathModified = resolvDir;
+              Unit = "tetrd-dns-arm.service";
+            };
+          };
+        };
+      })
+    ]
+  );
 }
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 93de2aeb2ded..d257f2d1380f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1757,6 +1757,7 @@ in
   temporal = runTest ./temporal.nix;
   terminal-emulators = handleTest ./terminal-emulators.nix { };
   test-containers-bittorrent = runTest ./test-containers-bittorrent.nix;
+  tetrd = runTest ./tetrd.nix;
   thanos = runTest ./thanos.nix;
   thelounge = handleTest ./thelounge.nix { };
   tiddlywiki = runTest ./tiddlywiki.nix;
diff --git a/nixos/tests/tetrd.nix b/nixos/tests/tetrd.nix
new file mode 100644
index 000000000000..c6df4f694c55
--- /dev/null
+++ b/nixos/tests/tetrd.nix
@@ -0,0 +1,133 @@
+{ ... }: {
+  name = "tetrd";
+
+  node.pkgsReadOnly = false;
+
+  nodes.machine = {
+    nixpkgs.config.allowUnfreePackages = [ "tetrd" ];
+    services.tetrd.enable = true;
+    networking.resolvconf.enable = true;
+  };
+
+  testScript = ''
+    # Fail fast: wait_until_* defaults to 900s.
+    DNS_TIMEOUT = 30
+
+    def start_tetrd():
+        machine.systemctl("start tetrd.service")
+        machine.wait_until_succeeds(
+            "systemctl is-active --quiet tetrd.service", timeout=DNS_TIMEOUT
+        )
+
+    def stop_tetrd():
+        machine.systemctl("stop tetrd.service")
+        machine.wait_until_fails(
+            "systemctl is-active --quiet tetrd.service", timeout=DNS_TIMEOUT
+        )
+
+    def assert_owner(path, ref):
+        machine.succeed(f'test "$(stat -c %u {path})" = "$(stat -c %u {ref})"')
+
+    def unit_has(unit, *needles):
+        text = machine.succeed(f"systemctl cat {unit}")
+        for n in needles:
+            if n not in text:
+                raise Exception(f"{unit} missing {n!r}")
+
+    def write_dns(ns):
+        machine.succeed(f"printf 'nameserver {ns}\\n' > /run/tetrd-dns/resolv.conf")
+
+    def wait_dns(ns, present=True):
+        cmd = f"resolvconf -l tetrd | grep -q {ns}"
+        if present:
+            machine.wait_until_succeeds(cmd, timeout=DNS_TIMEOUT)
+        else:
+            machine.wait_until_fails(cmd, timeout=DNS_TIMEOUT)
+
+    machine.wait_for_unit("multi-user.target")
+
+    with subtest("package and lnsock"):
+        for bin in ("tetrd", "tetrd-app", "tetrd-service"):
+            machine.succeed(f"test -x /run/current-system/sw/bin/{bin}")
+        machine.succeed("test -x /run/wrappers/bin/tetrd-lnsock")
+        machine.succeed("getent group tetrd-usb")
+
+        machine.succeed("mkdir -p /run/tetrd/run && touch /run/tetrd/run/tetrd.sock")
+        machine.succeed("/run/wrappers/bin/tetrd-lnsock /run/tetrd-deadbeef.sock")
+        machine.succeed("test -L /run/tetrd-deadbeef.sock")
+        machine.succeed("test \"$(readlink /run/tetrd-deadbeef.sock)\" = /run/tetrd/run/tetrd.sock")
+        for bad in (
+            "/run/tetrd-NOTHEX00.sock",  # uppercase
+            "/run/tetrd-abcd.sock",  # too short
+            "/tmp/evil.sock",
+            "/run/other.sock",
+        ):
+            machine.fail(f"/run/wrappers/bin/tetrd-lnsock {bad}")
+        machine.fail(
+            "/run/wrappers/bin/tetrd-lnsock /run/tetrd-"
+            + ("a" * 65)
+            + ".sock"
+        )
+        machine.succeed("ln -sfn /run/tetrd/run/tetrd.sock /run/tetrd-nothex.sock")
+        machine.succeed("/run/wrappers/bin/tetrd-lnsock --cleanup")
+        machine.fail("test -e /run/tetrd-deadbeef.sock")
+        machine.succeed("test -L /run/tetrd-nothex.sock")
+        machine.succeed("rm -f /run/tetrd-nothex.sock")
+
+    with subtest("service layout"):
+        start_tetrd()
+        unit_has(
+            "tetrd.service",
+            "CAP_NET_ADMIN",
+            "tetrd-usb",
+            "DevicePolicy=closed",
+            "DeviceAllow=char-usb_device",
+            "DeviceAllow=/dev/net/tun",
+            "/run/tetrd-dns/resolv.conf",
+        )
+        machine.fail("systemctl cat tetrd.service | grep -q CAP_DAC_OVERRIDE")
+        machine.succeed("test -d /run/tetrd/run -a -d /run/tetrd/etc")
+        machine.succeed("test -f /run/tetrd-dns/resolv.conf -a -f /run/tetrd/resolv.conf.state")
+        machine.fail("readlink /etc/resolv.conf | grep -q /run/tetrd")
+        machine.succeed("test -e /etc/resolv.conf")
+        assert_owner("/run/tetrd-dns/resolv.conf", "/run/tetrd-dns")
+        assert_owner("/run/tetrd/resolv.conf.state", "/run/tetrd")
+
+    with subtest("dns units present"):
+        machine.succeed("systemctl is-active --quiet tetrd-dns.path")
+        machine.succeed("systemctl is-active --quiet tetrd-dns.service")
+        unit_has("tetrd-dns.path", "PathModified=/run/tetrd-dns")
+        unit_has("tetrd-dns-arm.service", "tetrd-dns-apply.timer")
+
+    with subtest("resolvconf publish and clear"):
+        write_dns("1.1.1.1")
+        wait_dns("1.1.1.1")
+        machine.succeed("grep -q 1.1.1.1 /etc/resolv.conf")
+        machine.succeed(": > /run/tetrd-dns/resolv.conf")
+        wait_dns("1.1.1.1", present=False)
+
+    with subtest("apply oneshot"):
+        write_dns("8.8.8.8")
+        machine.systemctl("start tetrd-dns-apply.service")
+        wait_dns("8.8.8.8")
+        machine.succeed("grep -q 8.8.8.8 /etc/resolv.conf")
+
+    with subtest("stop clears resolvconf stanza"):
+        stop_tetrd()
+        machine.fail("resolvconf -l tetrd | grep -q 8.8.8.8")
+
+    with subtest("recreate missing resolv file keeps DNS watch"):
+        start_tetrd()
+        machine.wait_until_succeeds(
+            "test -f /run/tetrd-dns/resolv.conf", timeout=DNS_TIMEOUT
+        )
+        machine.succeed("rm -f /run/tetrd-dns/resolv.conf")
+        machine.wait_until_succeeds(
+            "test -f /run/tetrd-dns/resolv.conf", timeout=DNS_TIMEOUT
+        )
+        assert_owner("/run/tetrd-dns/resolv.conf", "/run/tetrd-dns")
+        write_dns("9.9.9.9")
+        wait_dns("9.9.9.9")
+        stop_tetrd()
+  '';
+}
