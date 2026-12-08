From: "repparw" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/auto-upgrade: add live-switch automatic rollback
Date: Tue, 08 Dec 2026 20:18:54 +0000
Message-ID: <599560.patch.0431898d6588@nixpkgs.nixlore.dev>
In-Reply-To: <599560@nixpkgs.nixlore.dev>
References: <599560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599560/commits/0431898d6588110bacfe90a50d6d23189ffc4765
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add system.autoUpgrade.rollback.{enable,timeout,healthCheck}. When enabled (switch operation only), the upgrade service builds the new system without touching the system profile or bootloader, arms a transient systemd-run guard timer, activates with switch-to-configuration test, and runs the optional healthCheck. On activation/healthCheck failure it immediately reverts to the previous generation; if the timer fires first (e.g. a hung healthCheck), the transient unit reverts live state and terminates the upgrade service. On success it disarms the timer, updates /nix/var/nix/profiles/system, and runs switch-to-configuration boot. With allowReboot, kernel/initrd changes keep the existing boot + rebootWindow + reboot path.

The option surface is deliberately implementation-agnostic: it can later delegate to nixos-rebuild-ng if that gains native rollback flags, and leaves room under rollback.* for future boot-time rollback.

Add a NixOS VM test covering failing, hung, passing, and no-op healthCheck scenarios.
---
 nixos/modules/tasks/auto-upgrade.nix  | 220 +++++++++++++++++++++++---
 nixos/tests/all-tests.nix             |   1 +
 nixos/tests/auto-upgrade-rollback.nix | 145 +++++++++++++++++
 3 files changed, 341 insertions(+), 25 deletions(-)
 create mode 100644 nixos/tests/auto-upgrade-rollback.nix

diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index a60fa6732406..a829f2b396e2 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -203,6 +203,48 @@ in
         '';
       };
 
+      rollback = lib.mkOption {
+        default = { };
+        description = ''
+          Configuration for automatic rollback of failed upgrades.
+        '';
+        type = lib.types.submodule {
+          options = {
+            enable = lib.mkEnableOption "automatic rollback of failed live upgrades";
+
+            timeout = lib.mkOption {
+              type = lib.types.str;
+              default = "60s";
+              example = "5min";
+              description = ''
+                Time span to wait for live-switch activation and
+                {option}`system.autoUpgrade.rollback.healthCheck` to succeed
+                before automatically rolling back to the previous generation.
+
+                This value must be a time span in the format specified by
+                {manpage}`systemd.time(7)`.
+              '';
+            };
+
+            healthCheck = lib.mkOption {
+              type = lib.types.nullOr lib.types.lines;
+              default = null;
+              example = ''
+                systemctl is-system-running --wait
+                curl -fsS http://127.0.0.1:8080/healthz
+              '';
+              description = ''
+                Shell script run after activating the new generation to verify
+                system health before committing it to the system profile and
+                bootloader. Must exit with status 0 before
+                {option}`system.autoUpgrade.rollback.timeout` elapses,
+                otherwise the upgrade is rolled back to the previous generation.
+              '';
+            };
+          };
+        };
+      };
+
     };
 
   };
@@ -222,6 +264,12 @@ in
           The option 'system.autoUpgrade.runGarbageCollection = true' requires 'nix.enable = true'.
         '';
       }
+      {
+        assertion = (cfg.rollback.enable -> cfg.operation == "switch");
+        message = ''
+          The option 'system.autoUpgrade.rollback.enable = true' requires 'system.autoUpgrade.operation = "switch"'.
+        '';
+      }
     ];
 
     system.autoUpgrade.flags = (
@@ -271,41 +319,163 @@ in
         let
           nixos-rebuild = "${config.system.build.nixos-rebuild}/bin/nixos-rebuild";
           date = "${pkgs.coreutils}/bin/date";
+          mktemp = "${pkgs.coreutils}/bin/mktemp";
           readlink = "${pkgs.coreutils}/bin/readlink";
+          rm = "${pkgs.coreutils}/bin/rm";
+          sleep = "${pkgs.coreutils}/bin/sleep";
+          tail = "${pkgs.coreutils}/bin/tail";
+          nix-env = "${config.nix.package.out}/bin/nix-env";
           shutdown = "${config.systemd.package}/bin/shutdown";
+          systemctl = "${config.systemd.package}/bin/systemctl";
+          systemd-run = "${config.systemd.package}/bin/systemd-run";
           upgradeFlag = lib.optional (cfg.channel == null && cfg.upgrade) "--upgrade";
+
+          rebootWindowCheck = lib.optionalString (cfg.rebootWindow != null) ''
+            current_time="$(${date} +%H:%M)"
+
+            lower="${cfg.rebootWindow.lower}"
+            upper="${cfg.rebootWindow.upper}"
+
+            if [[ "''${lower}" < "''${upper}" ]]; then
+              if [[ "''${current_time}" > "''${lower}" ]] && \
+                 [[ "''${current_time}" < "''${upper}" ]]; then
+                do_reboot="true"
+              else
+                do_reboot="false"
+              fi
+            else
+              # lower > upper, so we are crossing midnight (e.g. lower=23h, upper=6h)
+              # we want to reboot if cur > 23h or cur < 6h
+              if [[ "''${current_time}" < "''${upper}" ]] || \
+                 [[ "''${current_time}" > "''${lower}" ]]; then
+                do_reboot="true"
+              else
+                do_reboot="false"
+              fi
+            fi
+          '';
+
+          healthCheckScript = pkgs.writeShellScript "nixos-upgrade-health-check" ''
+            set -e
+            export PATH="$PATH:/run/current-system/sw/bin"
+            ${cfg.rollback.healthCheck}
+          '';
+
+          rollbackHelper = pkgs.writeShellScript "nixos-upgrade-rollback" ''
+            set -e
+            prev="$1"
+            state_file="$2"
+            tmpdir="$3"
+
+            if (set -C; printf 'rollback\n' > "$state_file") 2>/dev/null; then
+              echo "NixOS upgrade rollback timer triggered; reverting to $prev" >&2
+              "$prev/bin/switch-to-configuration" test
+              ${systemctl} kill -s SIGTERM nixos-upgrade.service 2>/dev/null || true
+              ${rm} -rf "$tmpdir"
+            fi
+          '';
         in
-        if cfg.allowReboot then
+        if cfg.rollback.enable then
           ''
-            ${nixos-rebuild} boot ${toString (cfg.flags ++ upgradeFlag)}
-            booted="$(${readlink} /run/booted-system/{initrd,kernel,kernel-modules})"
-            built="$(${readlink} /nix/var/nix/profiles/system/{initrd,kernel,kernel-modules})"
+            prev="$(${readlink} -f /run/current-system)"
+            tmpdir="$(${mktemp} -d /run/nixos-upgrade-rollback.XXXXXX)"
+            state_file="$tmpdir/state"
+            rollback_unit="nixos-upgrade-rollback"
+            trap '${rm} -rf "$tmpdir"' EXIT
+
+            build_out="$(cd "$tmpdir" && ${nixos-rebuild} build ${toString (cfg.flags ++ upgradeFlag)})"
+            if [ -L "$tmpdir/result" ]; then
+              built="$(${readlink} -f "$tmpdir/result")"
+            else
+              built="$(printf '%s\n' "$build_out" | ${tail} -n 1)"
+            fi
 
-            ${lib.optionalString (cfg.rebootWindow != null) ''
-              current_time="$(${date} +%H:%M)"
-
-              lower="${cfg.rebootWindow.lower}"
-              upper="${cfg.rebootWindow.upper}"
-
-              if [[ "''${lower}" < "''${upper}" ]]; then
-                if [[ "''${current_time}" > "''${lower}" ]] && \
-                   [[ "''${current_time}" < "''${upper}" ]]; then
-                  do_reboot="true"
-                else
-                  do_reboot="false"
-                fi
+            if [ -z "$built" ] || [ ! -x "$built/bin/switch-to-configuration" ]; then
+              echo "Failed to determine built system closure: '$built'" >&2
+              exit 1
+            fi
+
+            if [ "$built" = "$prev" ]; then
+              exit 0
+            fi
+
+            ${lib.optionalString cfg.allowReboot ''
+              booted_kernel="$(${readlink} /run/booted-system/{initrd,kernel,kernel-modules})"
+              built_kernel="$(${readlink} "$built"/{initrd,kernel,kernel-modules})"
+
+              if [ "$booted_kernel" != "$built_kernel" ]; then
+                ${nix-env} -p /nix/var/nix/profiles/system --set "$built"
+                "$built/bin/switch-to-configuration" boot
+                ${rebootWindowCheck}
+                ${lib.optionalString (cfg.rebootWindow != null) ''
+                  if [ "''${do_reboot}" != true ]; then
+                    echo "Outside of configured reboot window, skipping."
+                    exit 0
+                  fi
+                ''}
+                ${shutdown} -r +1
+                exit 0
+              fi
+            ''}
+
+            rollback_now() {
+              ${systemctl} stop "''${rollback_unit}.timer" 2>/dev/null || true
+              if (set -C; printf 'rollback\n' > "$state_file") 2>/dev/null; then
+                "$prev/bin/switch-to-configuration" test
               else
-                # lower > upper, so we are crossing midnight (e.g. lower=23h, upper=6h)
-                # we want to reboot if cur > 23h or cur < 6h
-                if [[ "''${current_time}" < "''${upper}" ]] || \
-                   [[ "''${current_time}" > "''${lower}" ]]; then
-                  do_reboot="true"
-                else
-                  do_reboot="false"
-                fi
+                while ${systemctl} is-active --quiet "''${rollback_unit}.service"; do
+                  ${sleep} 0.5
+                done
+              fi
+            }
+
+            ${systemctl} stop "''${rollback_unit}.timer" "''${rollback_unit}.service" 2>/dev/null || true
+            ${systemctl} reset-failed "''${rollback_unit}.timer" "''${rollback_unit}.service" 2>/dev/null || true
+
+            # Transient units live in /run/systemd/transient, so switch-to-configuration's
+            # daemon-reload and unit reconciliation never cancel this guard timer.
+            ${systemd-run} \
+              --on-active=${lib.escapeShellArg cfg.rollback.timeout} \
+              --timer-property=AccuracySec=1s \
+              --unit="$rollback_unit" \
+              --collect \
+              --description="Automatic rollback of NixOS upgrade" \
+              -- ${rollbackHelper} "$prev" "$state_file" "$tmpdir"
+
+            if ! "$built/bin/switch-to-configuration" test; then
+              echo "Activation of $built failed; rolling back to $prev" >&2
+              rollback_now
+              exit 1
+            fi
+
+            ${lib.optionalString (cfg.rollback.healthCheck != null) ''
+              if ! ${healthCheckScript}; then
+                echo "Health check failed for $built; rolling back to $prev" >&2
+                rollback_now
+                exit 1
               fi
             ''}
 
+            if (set -C; printf 'commit\n' > "$state_file") 2>/dev/null; then
+              ${systemctl} stop "''${rollback_unit}.timer" 2>/dev/null || true
+              ${nix-env} -p /nix/var/nix/profiles/system --set "$built"
+              "$built/bin/switch-to-configuration" boot
+            else
+              echo "Rollback timer already triggered before upgrade could commit." >&2
+              while ${systemctl} is-active --quiet "''${rollback_unit}.service"; do
+                ${sleep} 0.5
+              done
+              exit 1
+            fi
+          ''
+        else if cfg.allowReboot then
+          ''
+            ${nixos-rebuild} boot ${toString (cfg.flags ++ upgradeFlag)}
+            booted="$(${readlink} /run/booted-system/{initrd,kernel,kernel-modules})"
+            built="$(${readlink} /nix/var/nix/profiles/system/{initrd,kernel,kernel-modules})"
+
+            ${rebootWindowCheck}
+
             if [ "''${booted}" = "''${built}" ]; then
               ${nixos-rebuild} ${cfg.operation} ${toString cfg.flags}
             ${lib.optionalString (cfg.rebootWindow != null) ''
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index af6ef0de25b8..04e5ce08ef8e 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -312,6 +312,7 @@ in
   auth-mysql = runTest ./auth-mysql.nix;
   authelia = runTest ./authelia.nix;
   auto-cpufreq = runTest ./auto-cpufreq.nix;
+  auto-upgrade-rollback = runTest ./auto-upgrade-rollback.nix;
   autobrr = runTest ./autobrr.nix;
   autofs = runTest ./autofs.nix;
   autopush-rs = runTest ./autopush-rs.nix;
diff --git a/nixos/tests/auto-upgrade-rollback.nix b/nixos/tests/auto-upgrade-rollback.nix
new file mode 100644
index 000000000000..f70aceb0441d
--- /dev/null
+++ b/nixos/tests/auto-upgrade-rollback.nix
@@ -0,0 +1,145 @@
+{ pkgs, ... }:
+{
+  name = "auto-upgrade-rollback";
+
+  nodes.machine =
+    {
+      lib,
+      pkgs,
+      ...
+    }:
+    {
+      nix = {
+        enable = true;
+        settings = {
+          sandbox = false;
+          substituters = lib.mkForce [ ];
+          hashed-mirrors = null;
+          connect-timeout = 1;
+        };
+      };
+
+      system.switch.enable = true;
+
+      environment.etc."upgrade-generation".text = "v1";
+
+      specialisation.target-v2.configuration = {
+        environment.etc."upgrade-generation".text = lib.mkForce "v2";
+      };
+
+      system.autoUpgrade = {
+        enable = true;
+        upgrade = false;
+        persistent = false;
+        dates = "yearly";
+        flags = [
+          "--file"
+          "/run/upgrade-target.nix"
+        ];
+        rollback = {
+          enable = true;
+          timeout = "5s";
+          healthCheck = ''
+            cat /etc/upgrade-generation > /run/health-check-seen
+            mode="$(cat /run/health-check-mode 2>/dev/null || echo pass)"
+            case "$mode" in
+              pass)
+                test "$(cat /etc/upgrade-generation)" = "v2"
+                ;;
+              fail)
+                exit 1
+                ;;
+              hang)
+                sleep 60
+                ;;
+              *)
+                exit 2
+                ;;
+            esac
+          '';
+        };
+      };
+
+      system.extraDependencies = [
+        pkgs.bash
+        pkgs.coreutils
+      ];
+
+      # The upgrade service builds the fixture target with nix-build inside
+      # the VM, so the store must be writable and the VM needs enough memory
+      # for the daemon (mirrors nixos-rebuild-store-path).
+      virtualisation = {
+        cores = 2;
+        memorySize = 4096;
+        writableStore = true;
+      };
+    };
+
+  testScript =
+    let
+      ln = "${pkgs.coreutils}/bin/ln";
+    in
+    ''
+      machine.start()
+      machine.wait_for_unit("multi-user.target")
+
+      prev = machine.succeed("readlink -f /run/current-system").strip()
+      target = machine.succeed("readlink -f /run/current-system/specialisation/target-v2").strip()
+      assert prev != target, f"Expected distinct closures, both were {prev}"
+
+      # Seed the system profile so we can verify whether upgrades mutate it.
+      machine.succeed(f"nix-env -p /nix/var/nix/profiles/system --set {prev}")
+
+      # Point nixos-rebuild build at the pre-built target-v2 closure via a fast local derivation.
+      machine.succeed(
+          f"""cat > /run/upgrade-target.nix <<'EOF'
+      {{
+        config.system.build.toplevel = derivation {{
+          name = "nixos-system-target-v2";
+          system = builtins.currentSystem;
+          builder = "/bin/sh";
+          args = [ "-c" "${ln} -s {target} $out" ];
+          target = builtins.storePath "{target}";
+          ln = builtins.storePath "${ln}";
+        }};
+      }}
+      EOF"""
+      )
+
+      # Pre-build the fixture target so the upgrade service's nix-build is a
+      # lookup of a valid output rather than a fresh in-service build.
+      machine.succeed("nix-build /run/upgrade-target.nix --attr config.system.build.toplevel --no-out-link")
+
+      with subtest("Failing healthCheck reverts to previous generation"):
+          machine.succeed("rm -f /run/health-check-seen && printf fail > /run/health-check-mode")
+          machine.fail("systemctl start nixos-upgrade.service")
+          assert machine.succeed("cat /run/health-check-seen").strip() == "v2"
+          assert machine.succeed("readlink -f /run/current-system").strip() == prev
+          assert machine.succeed("cat /etc/upgrade-generation").strip() == "v1"
+          assert machine.succeed("readlink -f /nix/var/nix/profiles/system").strip() == prev
+          machine.fail("systemctl is-active nixos-upgrade-rollback.timer")
+
+      with subtest("Hung healthCheck triggers transient rollback timer"):
+          machine.succeed("rm -f /run/health-check-seen && printf hang > /run/health-check-mode")
+          machine.fail("systemctl start nixos-upgrade.service")
+          assert machine.succeed("cat /run/health-check-seen").strip() == "v2"
+          assert machine.succeed("readlink -f /run/current-system").strip() == prev
+          assert machine.succeed("cat /etc/upgrade-generation").strip() == "v1"
+          assert machine.succeed("readlink -f /nix/var/nix/profiles/system").strip() == prev
+          machine.fail("systemctl is-active nixos-upgrade-rollback.timer")
+
+      with subtest("Passing healthCheck commits the new generation"):
+          machine.succeed("rm -f /run/health-check-seen && printf pass > /run/health-check-mode")
+          machine.succeed("systemctl start nixos-upgrade.service")
+          assert machine.succeed("cat /run/health-check-seen").strip() == "v2"
+          assert machine.succeed("readlink -f /run/current-system").strip() == target
+          assert machine.succeed("cat /etc/upgrade-generation").strip() == "v2"
+          assert machine.succeed("readlink -f /nix/var/nix/profiles/system").strip() == target
+          machine.fail("systemctl is-active nixos-upgrade-rollback.timer")
+
+      with subtest("No-op when already running the target generation"):
+          machine.succeed("systemctl start nixos-upgrade.service")
+          assert machine.succeed("readlink -f /run/current-system").strip() == target
+          assert machine.succeed("readlink -f /nix/var/nix/profiles/system").strip() == target
+    '';
+}
