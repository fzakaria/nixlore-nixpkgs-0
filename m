From: "I.Sobir" <brutalsam90@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/limine: add expandGenerations and extraEntriesPosition options
Date: Sat, 28 Nov 2026 17:39:34 +0000
Message-ID: <594651.patch.a7590ff7c11e@nixpkgs.nixlore.dev>
In-Reply-To: <594651@nixpkgs.nixlore.dev>
References: <594651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594651/commits/a7590ff7c11ed0d570871f5cbc84e5790d4ba66b
X-GitHub-Login: brutalsam96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added two ux changes for limine config generation, one lets you choose
if you want extraEntries before actual values other lets you have Generations
unexpanded by default. Updated and rebased to also include rust rewrite
(limine-install-ng) with same options.
Updated based on suggestions, added normalization and cleaner descriptions.

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../manual/release-notes/rl-2705.section.md   |  2 +
 .../boot/loader/limine/limine-install.py      |  8 +++-
 .../system/boot/loader/limine/limine.nix      | 40 ++++++++++++++++++-
 nixos/tests/limine/default.nix                |  1 +
 nixos/tests/limine/menu-layout.nix            | 38 ++++++++++++++++++
 .../li/limine-install-ng/src/config.rs        | 13 ++++++
 .../li/limine-install-ng/src/install/conf.rs  | 17 ++++----
 .../by-name/li/limine-install-ng/src/tests.rs | 15 +++++++
 8 files changed, 123 insertions(+), 11 deletions(-)
 create mode 100644 nixos/tests/limine/menu-layout.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index afa29e9a8f53..e127318627c5 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -28,3 +28,5 @@
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
 - `limine-install-ng`, a Rust rewrite of the Limine bootloader installer, is available for testing. It removes Python from the installer closure and can be enabled with {option}`boot.loader.limine.enableNg`. Unlike the Python installer, it fails the installation when `limine bios-install`, `limine enroll-config` or `sbctl` fail instead of ignoring the error. The Python installer is deprecated and is planned to be replaced by `limine-install-ng` in a future release, so please report any issues.
+
+- The Limine boot menu layout can now be adjusted: {option}`boot.loader.limine.expandGenerations` controls whether the generation folders start expanded, and {option}`boot.loader.limine.extraEntriesPosition` can place {option}`boot.loader.limine.extraEntries` before the generation folders.
diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
index 65d6a1ca434f..d9ac5fd56443 100644
--- a/nixos/modules/system/boot/loader/limine/limine-install.py
+++ b/nixos/modules/system/boot/loader/limine/limine-install.py
@@ -588,7 +588,8 @@ def install_bootloader() -> None:
         group_name = (
             "generations" if profile == "system" else f"profile '{profile}'"
         )
-        config_file += f"/+{config('distroName')} {group_name}\n"
+        expand = "+" if config("expandGenerations") else ""
+        config_file += f"/{expand}{config('distroName')} {group_name}\n"
 
         isFirst = True
 
@@ -605,12 +606,15 @@ def install_bootloader() -> None:
     config_header += config_entry(
         1, current_system_boot_spec, str(config("distroName")), time, generation
     )
+    if config("extraEntriesPosition") == "beforeGenerations":
+        config_header += str(config("extraEntries"))
     config_file = config_header + config_file
 
     config_file_path = os.path.join(limine_install_dir, "limine.conf")
     config_file += f"\n# {config('distroName')} boot entries end here\n\n"
 
-    config_file += str(config("extraEntries"))
+    if config("extraEntriesPosition") == "end":
+        config_file += str(config("extraEntries"))
 
     with open(f"{config_file_path}.tmp", "w") as file:
         file.truncate()
diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
index 26cb86dfc619..d573f1c2e6b8 100644
--- a/nixos/modules/system/boot/loader/limine/limine.nix
+++ b/nixos/modules/system/boot/loader/limine/limine.nix
@@ -76,7 +76,13 @@ let
       resolution = cfg.resolution;
       maxGenerations = if cfg.maxGenerations == null then 0 else cfg.maxGenerations;
       hostArchitecture = pkgs.stdenv.hostPlatform.parsed.cpu;
-      extraEntries = cfg.extraEntries;
+      # `types.lines` does not guarantee a trailing newline, but the entries may be
+      # followed by the generation folders.
+      extraEntries = lib.optionalString (
+        cfg.extraEntries != ""
+      ) "${lib.removeSuffix "\n" cfg.extraEntries}\n";
+      extraEntriesPosition = cfg.extraEntriesPosition;
+      expandGenerations = cfg.expandGenerations;
       additionalFiles = cfg.additionalFiles;
       validateChecksums = cfg.validateChecksums;
     }
@@ -149,7 +155,37 @@ in
           path: boot():///efi/memtest86/memtest86.efi
       '';
       description = ''
-        A string which is appended to the end of limine.conf. The config format can be found [here](https://github.com/limine-bootloader/limine/blob/trunk/CONFIG.md).
+        A string which is appended to the end of `limine.conf` by default. The config format can be found [here](https://github.com/limine-bootloader/limine/blob/trunk/CONFIG.md).
+
+        See {option}`boot.loader.limine.extraEntriesPosition` to place these entries
+        before the generation folders instead.
+      '';
+    };
+
+    extraEntriesPosition = lib.mkOption {
+      default = "end";
+      type = lib.types.enum [
+        "end"
+        "beforeGenerations"
+      ];
+      example = "beforeGenerations";
+      description = ''
+        Where {option}`boot.loader.limine.extraEntries` are placed in the boot menu.
+
+        - `"end"`: after the generation folders, at the end of `limine.conf`.
+        - `"beforeGenerations"`: directly after the default entry, so the
+          generation folders are listed last.
+      '';
+    };
+
+    expandGenerations = lib.mkOption {
+      default = true;
+      type = lib.types.bool;
+      example = false;
+      description = ''
+        Whether the folders listing the generations of each system profile
+        are expanded when the boot menu opens. If disabled, they start
+        collapsed and can still be expanded from the menu.
       '';
     };
 
diff --git a/nixos/tests/limine/default.nix b/nixos/tests/limine/default.nix
index 35eddeed4759..7954f091283b 100644
--- a/nixos/tests/limine/default.nix
+++ b/nixos/tests/limine/default.nix
@@ -12,6 +12,7 @@ let
     stableEntry = ./stable-entry.nix;
     uefi = ./uefi.nix;
     distroName = ./distroName.nix;
+    menuLayout = ./menu-layout.nix;
   };
 in
 lib.mapAttrs (_: runTest) tests
diff --git a/nixos/tests/limine/menu-layout.nix b/nixos/tests/limine/menu-layout.nix
new file mode 100644
index 000000000000..8f29aae6d9c1
--- /dev/null
+++ b/nixos/tests/limine/menu-layout.nix
@@ -0,0 +1,38 @@
+{ pkgs, ... }:
+{
+  name = "menuLayout";
+  meta = {
+    inherit (pkgs.limine.meta) maintainers;
+  };
+
+  nodes.machine =
+    { ... }:
+    {
+      virtualisation.useBootLoader = true;
+      virtualisation.useEFIBoot = true;
+
+      boot.loader.efi.canTouchEfiVariables = true;
+      boot.loader.limine.enable = true;
+      boot.loader.limine.efiSupport = true;
+      boot.loader.limine.expandGenerations = false;
+      boot.loader.limine.extraEntriesPosition = "beforeGenerations";
+      # No trailing newline: the module has to add one before the generation folders.
+      boot.loader.limine.extraEntries = "/Extra entry\n    protocol: efi\n    path: boot():/EFI/extra.efi";
+      boot.loader.timeout = 0;
+    };
+
+  testScript = /* python */ ''
+    machine.start()
+    with subtest('Machine boots correctly'):
+      machine.wait_for_unit('multi-user.target')
+
+    with subtest('Generation folder starts collapsed'):
+      machine.succeed("grep -x '/NixOS generations' /boot/limine/limine.conf")
+      machine.fail("grep -F '/+NixOS generations' /boot/limine/limine.conf")
+
+    with subtest('Extra entries come before the generation folder'):
+      extra = int(machine.succeed("grep -nx '/Extra entry' /boot/limine/limine.conf | cut -d: -f1"))
+      gens = int(machine.succeed("grep -nx '/NixOS generations' /boot/limine/limine.conf | cut -d: -f1"))
+      assert extra < gens, f"extra entry on line {extra}, generations on line {gens}"
+  '';
+}
diff --git a/pkgs/by-name/li/limine-install-ng/src/config.rs b/pkgs/by-name/li/limine-install-ng/src/config.rs
index 83f85750132a..2683d6491030 100644
--- a/pkgs/by-name/li/limine-install-ng/src/config.rs
+++ b/pkgs/by-name/li/limine-install-ng/src/config.rs
@@ -36,11 +36,24 @@ pub struct InstallConfig {
     /// `0` keeps every generation.
     pub max_generations: usize,
     pub extra_entries: String,
+    pub extra_entries_position: ExtraEntriesPosition,
+    /// Whether the generation folders start expanded in the menu.
+    pub expand_generations: bool,
     /// Destination relative to the ESP, mapped to its source.
     pub additional_files: BTreeMap<String, PathBuf>,
     pub validate_checksums: bool,
 }
 
+/// Where the extra entries are placed in `limine.conf`.
+#[derive(Debug, Deserialize)]
+#[serde(rename_all = "camelCase")]
+pub enum ExtraEntriesPosition {
+    /// After the generation folders, at the end of the file.
+    End,
+    /// Directly after the default entry, before the generation folders.
+    BeforeGenerations,
+}
+
 #[derive(Debug, Deserialize)]
 #[serde(rename_all = "camelCase")]
 pub struct FileSystem {
diff --git a/pkgs/by-name/li/limine-install-ng/src/install/conf.rs b/pkgs/by-name/li/limine-install-ng/src/install/conf.rs
index f007492db3c4..089b0d2efa15 100644
--- a/pkgs/by-name/li/limine-install-ng/src/install/conf.rs
+++ b/pkgs/by-name/li/limine-install-ng/src/install/conf.rs
@@ -12,7 +12,7 @@ use anyhow::{Context, Result};
 
 use super::files::{BootFiles, file_name};
 use crate::bootspec::{BootJson, Xen, join_params};
-use crate::config::InstallConfig;
+use crate::config::{ExtraEntriesPosition, InstallConfig};
 use crate::profiles::{self, Profile};
 
 pub(super) fn render(
@@ -49,12 +49,13 @@ impl Renderer<'_> {
         }
         writeln!(header, "\n# {distro} boot entries start here")?;
 
+        let expand = if config.expand_generations { "+" } else { "" };
         let mut generations = String::new();
         let mut current_matches = Vec::new();
         for profile in Profile::all(profiles_dir)? {
             match profile.name() {
-                None => writeln!(generations, "/+{distro} generations")?,
-                Some(name) => writeln!(generations, "/+{distro} profile '{name}'")?,
+                None => writeln!(generations, "/{expand}{distro} generations")?,
+                Some(name) => writeln!(generations, "/{expand}{distro} profile '{name}'")?,
             }
             let mut numbers = profile.generations(config.max_generations)?;
             numbers.reverse();
@@ -76,10 +77,12 @@ impl Renderer<'_> {
         };
         header += &self.entry(1, &current, distro, time, generation)?;
 
-        let conf = format!(
-            "{header}{generations}\n# {distro} boot entries end here\n\n{}",
-            config.extra_entries
-        );
+        let (before, after) = match config.extra_entries_position {
+            ExtraEntriesPosition::End => ("", config.extra_entries.as_str()),
+            ExtraEntriesPosition::BeforeGenerations => (config.extra_entries.as_str(), ""),
+        };
+        let conf =
+            format!("{header}{before}{generations}\n# {distro} boot entries end here\n\n{after}");
         Ok(conf.trim().to_owned())
     }
 
diff --git a/pkgs/by-name/li/limine-install-ng/src/tests.rs b/pkgs/by-name/li/limine-install-ng/src/tests.rs
index 5df28fdefd1f..cb73c37649ce 100644
--- a/pkgs/by-name/li/limine-install-ng/src/tests.rs
+++ b/pkgs/by-name/li/limine-install-ng/src/tests.rs
@@ -109,6 +109,19 @@ fn installs_and_reinstalls() {
     assert!(!conf.contains(&t1), "{conf}");
     assert!(conf.contains("\n//+Generation 1\n"), "{conf}");
 
+    // The generation folders can start collapsed and be listed after the extra entries.
+    let conf = install(&config(json!({
+        "expandGenerations": false,
+        "extraEntriesPosition": "beforeGenerations",
+    })));
+    assert!(
+        conf.contains("\n/memtest\n  protocol: efi\n/NixOS generations\n"),
+        "{conf}"
+    );
+    assert!(conf.contains("\n/NixOS profile 'extra'\n"), "{conf}");
+    assert!(!conf.contains("/+NixOS"), "{conf}");
+    assert!(conf.ends_with("# NixOS boot entries end here"), "{conf}");
+
     fs::remove_dir_all(&base).unwrap();
 }
 
@@ -320,6 +333,8 @@ term_margin: 4
         "resolution": null,
         "maxGenerations": 0,
         "extraEntries": "/memtest\n  protocol: efi\n",
+        "extraEntriesPosition": "end",
+        "expandGenerations": true,
         "additionalFiles": { "efi/memtest/memtest.efi": path("store/mem-memtest/memtest.efi") },
         "validateChecksums": false,
     })
