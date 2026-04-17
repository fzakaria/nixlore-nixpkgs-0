From: "Noah Thornton" <noahthornton@utexas.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/systemd-boot: Add rememberLastChoice option
Date: Fri, 17 Apr 2026 19:03:58 +0000
Message-ID: <510984.patch.b4e57da6410b@nixpkgs.nixlore.dev>
In-Reply-To: <510984@nixpkgs.nixlore.dev>
References: <510984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510984/commits/b4e57da6410b8d5978199afc34549a2c11e970fe
X-GitHub-Login: micha4w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The systemd-boot configuration lacks the ability to remember the
last used choice. This feature is included with systemd-boot via the
`default @saved` option, which saves the last choice into an EFI
variable. Having this option is useful for when users have mutliple OSes
installed on a single machine but the boot loader is managed by nix-os.
---
 .../systemd-boot/systemd-boot-builder.py      |  8 +++++-
 .../boot/loader/systemd-boot/systemd-boot.nix | 20 +++++++++++++++
 nixos/tests/systemd-boot.nix                  | 25 +++++++++++++++++++
 3 files changed, 52 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index 90241b92cd5f..20b8f894a0e2 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -34,6 +34,7 @@ GRACEFUL = "@graceful@"
 COPY_EXTRA_FILES = "@copyExtraFiles@"
 CHECK_MOUNTPOINTS = "@checkMountpoints@"
 STORE_DIR = "@storeDir@"
+REMEMBER_LAST_CHOICE = "@rememberLastChoice@" == "1" # noqa: PLR0133
 
 @dataclass
 class BootSpec:
@@ -107,7 +108,12 @@ def write_loader_conf(profile: str | None, generation: int, specialisation: str
     tmp = LOADER_CONF.with_suffix(".tmp")
     with tmp.open('x') as f:
         f.write(f"timeout {TIMEOUT}\n")
-        f.write("default %s\n" % generation_conf_filename(profile, generation, specialisation))
+        if REMEMBER_LAST_CHOICE:
+            default_setting = "@saved"
+        else:
+            default_setting = generation_conf_filename(profile, generation, specialisation)
+        f.write("default %s\n" % default_setting)
+
         if not EDITOR:
             f.write("editor 0\n")
         if REBOOT_FOR_BITLOCKER:
diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index 28ba374272f3..18477efebbe6 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -55,6 +55,8 @@ let
 
       configurationLimit = if cfg.configurationLimit == null then 0 else cfg.configurationLimit;
 
+      rememberLastChoice = cfg.rememberLastChoice;
+
       inherit (cfg)
         consoleMode
         graceful
@@ -514,6 +516,20 @@ in
         )
       );
     };
+
+    rememberLastChoice = mkOption {
+      default = false;
+
+      type = types.bool;
+
+      description = ''
+        Remembers the last chosen systemd-boot entry. For example, given entries A and B. If B is
+        is selected, next boot B will automatically be highlighted instead of the latest generation.
+        This is done by setting `default @saved` within the systemd-boot config.
+
+        This option will not work properly unless `boot.loader.canTouchEfiVariables = true`
+      '';
+    };
   };
 
   config = mkIf cfg.enable {
@@ -541,6 +557,10 @@ in
           -> config.hardware.deviceTree.name != null;
         message = "Cannot install devicetree without 'config.hardware.deviceTree.enable' enabled and 'config.hardware.deviceTree.name' set";
       }
+      {
+        assertion = cfg.rememberLastChoice -> efi.canTouchEfiVariables;
+        message = "'boot.loader.systemd-boot.rememberLastChoice' requires 'boot.loader.efi.canTouchEfiVariables' to be set";
+      }
     ]
     ++ concatMap (filename: [
       {
diff --git a/nixos/tests/systemd-boot.nix b/nixos/tests/systemd-boot.nix
index 53f8db7a808c..efd330361aa1 100644
--- a/nixos/tests/systemd-boot.nix
+++ b/nixos/tests/systemd-boot.nix
@@ -654,4 +654,29 @@ in
       '';
     }
   );
+
+  rememberLastChoice = runTest (
+    { lib, ... }:
+    {
+      name = "systemd-boot-remember-last-choice";
+      meta.maintainers = with lib.maintainers; [ noar-t ];
+
+      nodes.machine = {
+        imports = [ common ];
+        boot.loader.systemd-boot.rememberLastChoice = true;
+      };
+
+      testScript = ''
+        machine.start()
+        machine.wait_for_unit("multi-user.target")
+
+        machine.succeed(
+            "test -e /boot/loader/loader.conf"
+        )
+        machine.succeed(
+            "grep -q '@saved' /boot/loader/loader.conf"
+        )
+      '';
+    }
+  );
 }
