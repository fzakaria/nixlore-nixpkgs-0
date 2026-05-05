From: "Olivier" <olive007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd-boot: add options for entry naming and date format
Date: Tue, 05 May 2026 17:56:28 +0000
Message-ID: <516959.patch.e2df40ed4ce5@nixpkgs.nixlore.dev>
In-Reply-To: <516959@nixpkgs.nixlore.dev>
References: <516959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516959/commits/e2df40ed4ce5b8676b57ea3481fd0f0ce472a3e1
X-GitHub-Login: olive007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds three new non-breaking options:
- entryNamePrefix: customize prefix for generation entries (max 20 chars)
- includeDistroName: toggle distro name in bootspec label
- dateFormat: strftime format for the build date shown in entry titles
---
 .../systemd-boot/systemd-boot-builder.py      |  21 ++-
 .../boot/loader/systemd-boot/systemd-boot.nix |  46 +++++
 nixos/tests/systemd-boot.nix                  | 162 ++++++++++++++++++
 3 files changed, 222 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index 8b6fb5414265..5b3c4718d56d 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -21,11 +21,12 @@ from pathlib import Path
 EFI_SYS_MOUNT_POINT = Path("@efiSysMountPoint@")
 BOOT_MOUNT_POINT = Path("@bootMountPoint@")
 LOADER_CONF = EFI_SYS_MOUNT_POINT / "loader/loader.conf"  # Always stored on the ESP
-NIXOS_DIR = Path(
-    "@nixosDir@".strip("/")
-)  # Path relative to the XBOOTLDR or ESP mount point
+NIXOS_DIR = Path("@nixosDir@".strip("/")) # Path relative to the XBOOTLDR or ESP mount point
 TIMEOUT = "@timeout@"
-EDITOR = "@editor@" == "1"  # noqa: PLR0133
+EDITOR = "@editor@" == "1" # noqa: PLR0133
+ENTRY_NAME_PREFIX = "@entryNamePrefix@"
+INCLUDE_DISTRO_NAME = bool("@includeDistroName@")
+DATE_FORMAT = "@dateFormat@"
 CONSOLE_MODE = "@consoleMode@"
 DISTRO_NAME = "@distroName@"
 NIX = "@nix@"
@@ -403,14 +404,20 @@ def boot_file(
 
     kernel_params = " ".join([f"init={bootspec.init}"] + bootspec.kernelParams)
     build_time = int(system_dir(profile, generation, specialisation).stat().st_ctime)
-    build_date = datetime.datetime.fromtimestamp(build_time).strftime("%F")
+    build_date = datetime.datetime.fromtimestamp(build_time).strftime(DATE_FORMAT)
 
-    title = "{name}{profile}{specialisation} (Generation {generation} {label}, built on {build_date})".format(
+    label = bootspec.label
+    distro_name_prefix = f"{DISTRO_NAME} "
+    if not INCLUDE_DISTRO_NAME and label.startswith(distro_name_prefix):
+        label = label[len(distro_name_prefix):]
+
+    title = "{name}{profile}{specialisation} ({prefix}{generation} {label}, built on {build_date})".format(
         name=DISTRO_NAME,
         profile=" [" + profile + "]" if profile else "",
         specialisation=" (%s)" % specialisation if specialisation else "",
+        prefix=ENTRY_NAME_PREFIX,
         generation=generation,
-        label=bootspec.label,
+        label=label,
         build_date=build_date,
     )
     boot_entry = (
diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index 31590bb1101b..ea78125d3ce4 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -29,6 +29,13 @@ let
           $out
       '';
 
+  escapePythonString =
+    s:
+    let
+      json = builtins.toJSON s;
+    in
+    builtins.substring 1 (builtins.stringLength json - 2) json;
+
   edk2ShellEspPath = "efi/edk2-uefi-shell/shell.efi";
 
   systemdBootBuilder = pkgs.replaceVarsWith {
@@ -53,10 +60,17 @@ let
 
       configurationLimit = if cfg.configurationLimit == null then 0 else cfg.configurationLimit;
 
+      # These are substituted inside "..." in the Python script. JSON string escapes
+      # are also valid Python string escapes, so quotes, backslashes and newlines are
+      # embedded safely. The outer JSON quotes are stripped.
+      dateFormat = escapePythonString cfg.dateFormat;
+      entryNamePrefix = escapePythonString cfg.entryNamePrefix;
+
       inherit (cfg)
         consoleMode
         graceful
         editor
+        includeDistroName
         rebootForBitlocker
         ;
 
@@ -219,6 +233,38 @@ in
       '';
     };
 
+    entryNamePrefix = mkOption {
+      default = "Generation ";
+      example = "Gen ";
+      type = types.addCheck types.str (value: stringLength value <= 20);
+
+      description = ''
+        Prefix shown before the generation number in systemd-boot entries,
+        in the entry title.
+        Must be at most 20 characters.
+      '';
+    };
+
+    includeDistroName = mkOption {
+      default = true;
+      type = types.bool;
+      description = ''
+        Whether to include the distro name prefix (for example `NixOS`) in the
+        bootspec label after the generation number in systemd-boot entries.
+      '';
+    };
+
+    dateFormat = mkOption {
+      default = "%F";
+      example = "%Y-%b-%d";
+      type = types.str;
+      description = ''
+        `strftime` format used for the build date shown in systemd-boot entry titles.
+        The default produces ISO 8601 dates such as `2026-12-04`; use
+        `"%Y-%b-%d"` for dates with a month abbreviation such as `2026-Dec-04`.
+      '';
+    };
+
     xbootldrMountPoint = mkOption {
       default = null;
       type = types.nullOr types.str;
diff --git a/nixos/tests/systemd-boot.nix b/nixos/tests/systemd-boot.nix
index 24605b6b7eea..aa5e96bd4352 100644
--- a/nixos/tests/systemd-boot.nix
+++ b/nixos/tests/systemd-boot.nix
@@ -281,6 +281,168 @@ in
     }
   );
 
+  entryFormattingWithPrefixAndDistroName = runTest (
+    { lib, ... }:
+    {
+      name = "systemd-boot-entry-formatting-with-prefix-and-distro-name";
+      meta.maintainers = with lib.maintainers; [ julienmalka ];
+
+      nodes.machine =
+        { ... }:
+        {
+          imports = [ common ];
+          boot.loader.systemd-boot.entryNamePrefix = "Gen ";
+          boot.loader.systemd-boot.includeDistroName = true;
+          boot.loader.systemd-boot.dateFormat = "%Y-%b-%d";
+        };
+
+      testScript = ''
+        machine.start()
+        machine.wait_for_unit("multi-user.target")
+
+        machine.succeed("ls /boot/loader/entries/nixos-*.conf")
+        machine.succeed(
+            r"grep -Eq '^title NixOS \(Gen 1 NixOS [^,]+, built on [0-9]{4}-[A-Za-z]{3}-[0-9]{2}\)$' /boot/loader/entries/nixos-*.conf"
+        )
+      '';
+    }
+  );
+
+  entryFormattingWithPrefixWithoutDistroName = runTest (
+    { lib, ... }:
+    {
+      name = "systemd-boot-entry-formatting-with-prefix-without-distro-name";
+      meta.maintainers = with lib.maintainers; [ julienmalka ];
+
+      nodes.machine =
+        { ... }:
+        {
+          imports = [ common ];
+          boot.loader.systemd-boot.entryNamePrefix = "Gen ";
+          boot.loader.systemd-boot.includeDistroName = false;
+          boot.loader.systemd-boot.dateFormat = "%Y-%b-%d";
+        };
+
+      testScript = ''
+        machine.start()
+        machine.wait_for_unit("multi-user.target")
+
+        machine.succeed("ls /boot/loader/entries/nixos-*.conf")
+        machine.succeed(
+            r"grep -Eq '^title NixOS \(Gen 1 [^,]+, built on [0-9]{4}-[A-Za-z]{3}-[0-9]{2}\)$' /boot/loader/entries/nixos-*.conf"
+        )
+        machine.fail(
+            r"grep -Eq '^title NixOS \(Gen 1 NixOS ' /boot/loader/entries/nixos-*.conf"
+        )
+      '';
+    }
+  );
+
+  entryFormattingWithSpecialCharacters = runTest (
+    { lib, ... }:
+    {
+      name = "systemd-boot-entry-formatting-with-special-characters";
+      meta.maintainers = with lib.maintainers; [ julienmalka ];
+
+      nodes.machine =
+        { ... }:
+        {
+          imports = [ common ];
+          # Quotes and backslashes must not break the generated Python script
+          boot.loader.systemd-boot.entryNamePrefix = "G\"\\ ";
+          boot.loader.systemd-boot.dateFormat = "\"%Y\\%m\"";
+        };
+
+      testScript = ''
+        machine.start()
+        machine.wait_for_unit("multi-user.target")
+
+        machine.succeed(
+            r"""grep -Eq '^title NixOS \(G"\\ 1 NixOS [^,]+, built on "[0-9]{4}\\[0-9]{2}"\)$' /boot/loader/entries/nixos-*.conf"""
+        )
+      '';
+    }
+  );
+
+  entryFormattingWithDistroName = runTest (
+    { lib, ... }:
+    {
+      name = "systemd-boot-entry-formatting-with-distro-name";
+      meta.maintainers = with lib.maintainers; [ julienmalka ];
+
+      nodes.machine =
+        { ... }:
+        {
+          imports = [ common ];
+          boot.loader.systemd-boot.includeDistroName = true;
+          boot.loader.systemd-boot.dateFormat = "%Y-%b-%d";
+        };
+
+      testScript = ''
+        machine.start()
+        machine.wait_for_unit("multi-user.target")
+
+        machine.succeed("ls /boot/loader/entries/nixos-*.conf")
+        machine.succeed(
+            r"grep -Eq '^title NixOS \(Generation 1 NixOS [^,]+, built on [0-9]{4}-[A-Za-z]{3}-[0-9]{2}\)$' /boot/loader/entries/nixos-*.conf"
+        )
+      '';
+    }
+  );
+
+  entryFormattingWithoutDistroName = runTest (
+    { lib, ... }:
+    {
+      name = "systemd-boot-entry-formatting-without-distro-name";
+      meta.maintainers = with lib.maintainers; [ julienmalka ];
+
+      nodes.machine =
+        { ... }:
+        {
+          imports = [ common ];
+          boot.loader.systemd-boot.includeDistroName = false;
+          boot.loader.systemd-boot.dateFormat = "%Y-%b-%d";
+        };
+
+      testScript = ''
+        machine.start()
+        machine.wait_for_unit("multi-user.target")
+
+        machine.succeed("ls /boot/loader/entries/nixos-*.conf")
+        machine.succeed(
+            r"grep -Eq '^title NixOS \(Generation 1 [^,]+, built on [0-9]{4}-[A-Za-z]{3}-[0-9]{2}\)$' /boot/loader/entries/nixos-*.conf"
+        )
+        machine.fail(
+            r"grep -Eq '^title NixOS \(Generation 1 NixOS ' /boot/loader/entries/nixos-*.conf"
+        )
+      '';
+    }
+  );
+
+  dateFormat = runTest (
+    { lib, ... }:
+    {
+      name = "systemd-boot-date-format";
+      meta.maintainers = with lib.maintainers; [ julienmalka ];
+
+      nodes.machine =
+        { ... }:
+        {
+          imports = [ common ];
+          boot.loader.systemd-boot.dateFormat = "%Y-%b-%d";
+        };
+
+      testScript = ''
+        machine.start()
+        machine.wait_for_unit("multi-user.target")
+
+        machine.succeed(
+            r"grep -Eq '^title NixOS \(Generation 1 [^,]+, built on [0-9]{4}-[A-Za-z]{3}-[0-9]{2}\)$' /boot/loader/entries/nixos-*.conf"
+        )
+      '';
+    }
+  );
+
   # Test that systemd-boot works with secure boot
   secureBoot = runTest (
     { pkgs, lib, ... }:
