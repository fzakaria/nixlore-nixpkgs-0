From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/44] nixos/qemu-vm: replace postBootCommands by a systemd service
Date: Tue, 07 Apr 2026 20:59:59 +0000
Message-ID: <507729.patch.7508a0338e13@nixpkgs.nixlore.dev>
In-Reply-To: <507729@nixpkgs.nixlore.dev>
References: <507729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507729/commits/7508a0338e13e9068e70df45b31f104ef9fdfb6a
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reapply the systemd service approach for registering nix store paths
in QEMU VMs that was introduced in #490967, fixing the ordering issue
that caused it to be reverted in #496623.

The service previously ran in multi-user.target with
After=nix-daemon, racing with the test backdoor and other services.
nix-store --load-db writes directly to the SQLite DB without needing
the daemon, so move the service to sysinit.target with
DefaultDependencies=false. This ensures the store DB is populated
before any regular service starts.

Requires the accompanying channel.nix change to also convert the
channel init from boot.postBootCommands to a systemd service,
since postBootCommands runs before systemd and can no longer rely
on the store DB being loaded at that point.
---
 nixos/modules/virtualisation/qemu-vm.nix | 37 ++++++++++++++++++++----
 1 file changed, 32 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 5f001e05aa47..f0ff6fb1d475 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -1236,11 +1236,38 @@ in
     # allow `system.build.toplevel' to be included.  (If we had a direct
     # reference to ${regInfo} here, then we would get a cyclic
     # dependency.)
-    boot.postBootCommands = lib.mkIf config.nix.enable ''
-      if [[ "$(cat /proc/cmdline)" =~ regInfo=([^ ]*) ]]; then
-        ${config.nix.package.out}/bin/nix-store --load-db < ''${BASH_REMATCH[1]}
-      fi
-    '';
+    systemd.services.register-nix-paths = lib.mkIf config.nix.enable {
+      # Run early during boot so the nix store DB is populated before any
+      # service (or test backdoor) tries to use nix commands.
+      # nix-store --load-db writes to the SQLite DB directly, so it does not
+      # need the nix-daemon.
+      unitConfig.DefaultDependencies = false;
+      wantedBy = [
+        "sysinit.target"
+      ];
+      before = [
+        "sysinit.target"
+        "shutdown.target"
+        "nix-daemon.socket"
+        "nix-daemon.service"
+      ];
+      after = [
+        "local-fs.target"
+      ];
+      conflicts = [
+        "shutdown.target"
+      ];
+      restartIfChanged = false;
+      serviceConfig = {
+        Type = "oneshot";
+        RemainAfterExit = true;
+      };
+      script = ''
+        if [[ "$(cat /proc/cmdline)" =~ regInfo=([^ ]*) ]]; then
+          ${lib.getExe' config.nix.package.out "nix-store"} --load-db < "''${BASH_REMATCH[1]}"
+        fi
+      '';
+    };
 
     boot.initrd.availableKernelModules =
       optional (cfg.qemu.diskInterface == "scsi") "sym53c8xx" ++ optional (cfg.tpm.enable) "tpm_tis";
