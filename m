From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-boot: add keepBooted option (default true)
Date: Sat, 05 Dec 2026 12:17:11 +0000
Message-ID: <597909.patch.ffab5f2d97b5@nixpkgs.nixlore.dev>
In-Reply-To: <597909@nixpkgs.nixlore.dev>
References: <597909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597909/commits/ffab5f2d97b5c99fffa19fd8455b69acd8a47a32
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../systemd-boot/systemd-boot-builder.py      | 24 ++++++++++++++++++-
 .../boot/loader/systemd-boot/systemd-boot.nix | 11 +++++++++
 2 files changed, 34 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index 8b6fb5414265..ee30624a437b 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -31,6 +31,7 @@ DISTRO_NAME = "@distroName@"
 NIX = "@nix@"
 SYSTEMD = "@systemd@"
 CONFIGURATION_LIMIT = int("@configurationLimit@")
+KEEP_BOOTED = "@keepBooted@" == "1"
 REBOOT_FOR_BITLOCKER = bool("@rebootForBitlocker@")
 CAN_TOUCH_EFI_VARIABLES = "@canTouchEfiVariables@" == "1"
 GRACEFUL = "@graceful@" == "1"
@@ -433,6 +434,22 @@ def boot_file(
     return (list(filter(None, [kernel, initrd, devicetree, entry])), bootctl_id)
 
 
+def _find_booted_generation(
+    configurations: list[SystemIdentifier],
+) -> SystemIdentifier | None:
+    booted = Path("/run/booted-system")
+    if not booted.exists():
+        return None
+    booted_target = booted.resolve()
+    for c in reversed(configurations):
+        if (
+            Path(f"/nix/var/nix/profiles/system-{c.generation}-link").resolve()
+            == booted_target
+        ):
+            return c
+    return None
+
+
 def get_generations(profile: str | None = None) -> list[SystemIdentifier]:
     gen_list = run(
         [
@@ -454,7 +471,12 @@ def get_generations(profile: str | None = None) -> list[SystemIdentifier]:
         )
         for line in gen_lines
     ]
-    return configurations[-configurationLimit:]
+    limited = configurations[-configurationLimit:]
+    if KEEP_BOOTED and profile is None and configurationLimit > 1:
+        booted = _find_booted_generation(configurations)
+        if booted is not None and booted not in limited:
+            return [booted] + configurations[-(configurationLimit - 1) :]
+    return limited
 
 
 def cleanup_esp() -> None:
diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index 31590bb1101b..8794e8656026 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -57,6 +57,7 @@ let
         consoleMode
         graceful
         editor
+        keepBooted
         rebootForBitlocker
         ;
 
@@ -244,6 +245,16 @@ in
       '';
     };
 
+    keepBooted = mkOption {
+      default = true;
+      type = types.bool;
+      description = ''
+        Whether to always keep the currently booted generation (`/run/booted-system`)
+        in the boot menu when `configurationLimit` is greater than 1, even if newer
+        generations would otherwise push it out of the limit.
+      '';
+    };
+
     installDeviceTree = mkOption {
       default = with config.hardware.deviceTree; enable && name != null;
       defaultText = "with config.hardware.deviceTree; enable && name != null";
