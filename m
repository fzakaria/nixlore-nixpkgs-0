From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-boot: implement boot.loader.systemd-boot.relaxEspChecks
Date: Tue, 18 Aug 2026 19:31:43 +0000
Message-ID: <554031.patch.a7f633a385e2@nixpkgs.nixlore.dev>
In-Reply-To: <554031@nixpkgs.nixlore.dev>
References: <554031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554031/commits/a7f633a385e2d6add3551d0a6db57effebc9ab12
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../loader/systemd-boot/systemd-boot-builder.py   |  4 ++++
 .../boot/loader/systemd-boot/systemd-boot.nix     | 15 +++++++++++++++
 2 files changed, 19 insertions(+)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index 3e917a7cf48f..e788ca541871 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -31,6 +31,7 @@ DISTRO_NAME = "@distroName@"
 NIX = "@nix@"
 SYSTEMD = "@systemd@"
 CONFIGURATION_LIMIT = int("@configurationLimit@")
+SYSTEMD_RELAX_ESP_CHECKS = "@relaxEspChecks@"
 REBOOT_FOR_BITLOCKER = bool("@rebootForBitlocker@")
 CAN_TOUCH_EFI_VARIABLES = "@canTouchEfiVariables@" == "1"
 GRACEFUL = "@graceful@" == "1"
@@ -502,6 +503,9 @@ def install_bootloader(args: argparse.Namespace) -> None:
         bootctl_flags.append("--graceful")
 
     if os.getenv("NIXOS_INSTALL_BOOTLOADER") == "1":
+
+        os.environ["SYSTEMD_RELAX_ESP_CHECKS"] = SYSTEMD_RELAX_ESP_CHECKS
+
         # bootctl uses fopen() with modes "wxe" and fails if the file exists.
         LOADER_CONF.unlink(missing_ok=True)
 
diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index 31590bb1101b..9de769efa9b9 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -56,6 +56,7 @@ let
       inherit (cfg)
         consoleMode
         graceful
+        relaxEspChecks
         editor
         rebootForBitlocker
         ;
@@ -418,6 +419,20 @@ in
       '';
     };
 
+    relaxEspChecks = mkOption {
+      default = false;
+
+      type = types.bool;
+
+      description = ''
+        Invoke `bootctl install` with the `SYSTEMD_RELAX_ESP_CHECKS` variable
+        set to 1.
+
+        This can be useful when your ESP is trying to use a filesystem other
+        than vfat, or when the partition has the incorrect partition type GUID.
+      '';
+    };
+
     bootCounting = {
       enable = mkEnableOption ''
         [Automatic Boot Assessment](https://systemd.io/AUTOMATIC_BOOT_ASSESSMENT/).
