From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/modules/steve: init
Date: Sat, 28 Nov 2026 16:52:27 +0000
Message-ID: <594632.patch.af65e81bd8b5@nixpkgs.nixlore.dev>
In-Reply-To: <594632@nixpkgs.nixlore.dev>
References: <594632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594632/commits/af65e81bd8b51a4a3477d1e594cb2b628ff5d535
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This introduces a way to run the system-wide GNU Make-compatible
jobserver on a NixOS system.

This allows full utilization of a jobserver and its advantages to
regulate builds on loaded machines.

Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 .../manual/release-notes/rl-2705.section.md   |   2 +-
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/system/steve.nix       | 179 ++++++++++++++++++
 3 files changed, 181 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/system/steve.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 9f51955a14f9..09bdc78a1f32 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -10,7 +10,7 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- Create the first release note entry in this section!
+- [steve](https://gitweb.gentoo.org/proj/steve.git/), a system-wide GNU Make-compatible jobserver, is available as [services.steve](#opt-services.steve.enable). It regulates interactive and Nix builds on loaded machines according to various policies (memory pressure, loadavg pressure).
 
 ## Backward Incompatibilities {#sec-release-27.05-incompatibilities}
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 2ab191f2b0d6..428c0ec9c0fe 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1650,6 +1650,7 @@
   ./services/system/nvme-rs.nix
   ./services/system/saslauthd.nix
   ./services/system/self-deploy.nix
+  ./services/system/steve.nix
   ./services/system/swapspace.nix
   ./services/system/systembus-notify.nix
   ./services/system/systemd-lock-handler.nix
diff --git a/nixos/modules/services/system/steve.nix b/nixos/modules/services/system/steve.nix
new file mode 100644
index 000000000000..f77248eac42f
--- /dev/null
+++ b/nixos/modules/services/system/steve.nix
@@ -0,0 +1,179 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.steve;
+in
+{
+  options.services.steve = {
+    enable = lib.mkEnableOption "steve, a system-wide GNU Make-compatible jobserver";
+
+    enableAutomaticSandboxPathSetup = lib.mkEnableOption ''
+      automatic installation of {option}`service.steve.device` to
+      {option}`nix.settings.sandbox-paths` so that sandboxed builds
+      automatically can reach the jobserver pool.
+    '';
+
+    enableAutomaticJobserverAdvertisement = lib.mkEnableOption ''
+      automatic advertisement of jobserver availability by exporting
+      `MAKEFLAGS=--jobserver-auth=fifo:<device>` for the Nix daemon and for
+      interactive shells.
+
+      This lead builds to automatically use the system-wide pool.
+    '';
+
+    package = lib.mkPackageOption pkgs "steve" { };
+
+    device = lib.mkOption {
+      type = lib.types.str;
+      default = "/dev/steve";
+      description = ''
+        Device to create and serve the jobserver on. It is bind-mounted into
+        build sandboxes.
+      '';
+    };
+
+    jobs = lib.mkOption {
+      type = lib.types.ints.unsigned;
+      default = 0;
+      description = ''
+        Size of the global token pool. `0` uses the number of online CPUs.
+
+        Note that concurrent clients each hold one *implicit* token, so the
+        number of simultaneously running jobs is approximately
+        `jobs + number-of-clients`.
+      '';
+    };
+
+    minJobs = lib.mkOption {
+      type = lib.types.ints.unsigned;
+      default = 1;
+      description = ''
+        Number of jobs that keep running even when the resource limits are attained.
+        This is useful to ensure that throttled build still makes progress.
+
+        Must not exceed {option}`services.steve.jobs`.
+      '';
+    };
+
+    maxLoadAverage = lib.mkOption {
+      type = lib.types.nullOr lib.types.numbers.positive;
+      default = null;
+      example = 16;
+      description = ''
+        Refuse tokens while the number of runnable threads is at or above this
+        value. `null` disables load-based throttling.
+
+        WARNING: this is NOT compared against the kernel 1/5/15 minute load averages.
+        steve reads the `nr_running` field of `/proc/loadavg`, minus one for itself.
+      '';
+    };
+
+    perProcessLimit = lib.mkOption {
+      type = lib.types.nullOr lib.types.ints.positive;
+      default = null;
+      description = ''
+        Maximum number of tokens a single client may hold.
+        Use this to impose some fairness and avoid a client to hold all the tokens.
+
+        `null` means unlimited.
+      '';
+    };
+
+    minMemoryAvailable = lib.mkOption {
+      type = lib.types.nullOr lib.types.ints.unsigned;
+      default = null;
+      example = 2048;
+      description = ''
+        Refuse tokens while less than this many MiB of memory are available.
+        `null` disables memory-based throttling.
+
+        Enabling this makes steve read `/proc/meminfo` while serving tokens.
+
+        For overhead reasons, prefer {option}`services.steve.maxLoadAverage`
+        unless memory pressure is the actual problem.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable (
+    lib.mkMerge [
+      {
+        assertions = [
+          {
+            assertion = cfg.minJobs <= cfg.jobs || cfg.jobs == 0;
+            message = ''
+              services.steve.minJobs (${toString cfg.minJobs}) must not exceed
+              services.steve.jobs (${toString cfg.jobs}).
+            '';
+          }
+        ];
+
+        services.udev.extraRules = ''
+          ACTION=="add", ENV{DEVNAME}=="${cfg.device}", GROUP="nixbld", MODE="0660"
+        '';
+
+        systemd.services.steve = {
+          description = "System-wide GNU Make jobserver";
+          wantedBy = [ "multi-user.target" ];
+
+          # This is important for ongoing builds, treat it like the Nix daemon.
+          restartIfChanged = false;
+          unitConfig.StartLimitIntervalSec = 60;
+          serviceConfig = {
+            ExecStart = lib.escapeShellArgs (
+              [
+                (lib.getExe cfg.package)
+                "--jobs=${toString cfg.jobs}"
+                "--min-jobs=${toString cfg.minJobs}"
+                "--dev-name=${baseNameOf cfg.device}"
+              ]
+              ++ lib.optional (cfg.maxLoadAverage != null) "--load-average=${toString cfg.maxLoadAverage}"
+              ++ lib.optional (cfg.perProcessLimit != null) "--per-process-limit=${toString cfg.perProcessLimit}"
+              ++ lib.optional (
+                cfg.minMemoryAvailable != null
+              ) "--min-memory-avail=${toString cfg.minMemoryAvailable}"
+            );
+            Restart = "on-failure";
+            RestartSec = "1s";
+
+            # open("/dev/cuse") has to happen as root then privilege dropping
+            # will take place.
+            Type = "exec";
+
+            # Clients must be able to return their tokens so it must NOT be
+            # KillMode=mixed.
+            KillMode = "control-group";
+            TimeoutStopSec = "5s";
+
+            PrivateTmp = true;
+            ProtectSystem = "strict";
+            ProtectHome = true;
+            ProtectKernelTunables = true;
+            ProtectKernelModules = true;
+            ProtectControlGroups = true;
+            RestrictAddressFamilies = [ "AF_UNIX" ];
+            RestrictNamespaces = true;
+            LockPersonality = true;
+            # TODO: test this.
+            # MemoryDenyWriteExecute = true;
+            SystemCallFilter = [ "@system-service" ];
+          };
+        };
+      }
+
+      (lib.mkIf cfg.enableAutomaticSandboxPathSetup {
+        nix.settings.sandbox-paths = [ cfg.device ];
+      })
+
+      (lib.mkIf cfg.enableAutomaticJobserverAdvertisement {
+        # As soon as this gets passed, `stdenv/setup.sh` and co. will stop passing -j, see `inJobserver` function.
+        nix.envVars.MAKEFLAGS = lib.mkDefault "--jobserver-auth=fifo:${cfg.device}";
+        environment.sessionVariables.MAKEFLAGS = lib.mkDefault "--jobserver-auth=fifo:${cfg.device}";
+      })
+    ]
+  );
+}
