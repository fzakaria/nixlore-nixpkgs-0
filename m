From: "Cathal Mullan" <contact@cathal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/switchable-system: move switch inhibitors to Rust
Date: Wed, 09 Dec 2026 19:00:44 +0000
Message-ID: <599980.patch.d417355a0723@nixpkgs.nixlore.dev>
In-Reply-To: <599980@nixpkgs.nixlore.dev>
References: <599980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599980/commits/d417355a07234d055aa50e2a72ddbbb7218f0ff9
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../system/activation/switchable-system.nix   | 69 -------------------
 .../sw/switch-to-configuration-ng/Cargo.lock  | 20 ++++++
 .../sw/switch-to-configuration-ng/Cargo.toml  |  1 +
 .../sw/switch-to-configuration-ng/src/main.rs | 68 +++++++++++++++++-
 4 files changed, 87 insertions(+), 71 deletions(-)

diff --git a/nixos/modules/system/activation/switchable-system.nix b/nixos/modules/system/activation/switchable-system.nix
index 7919cc5804aa..01d35b445831 100644
--- a/nixos/modules/system/activation/switchable-system.nix
+++ b/nixos/modules/system/activation/switchable-system.nix
@@ -72,75 +72,6 @@
       '';
 
       build.inhibitSwitch = pkgs.writers.writeJSON "switch-inhibitors" config.system.switch.inhibitors;
-
-      preSwitchChecks.switchInhibitors =
-        let
-          jq = lib.getExe pkgs.jq;
-          empty = pkgs.writeText "empty-inhibitors" "{}";
-        in
-        # bash
-        ''
-          incoming="''${1-}"
-          action="''${2-}"
-
-          case "$action" in
-            boot|dry-activate)
-              echo "Not checking switch inhibitors (action = $action)"
-              exit
-              ;;
-          esac
-
-          echo -n "Checking switch inhibitors..."
-
-          current_inhibitors="/run/current-system/switch-inhibitors"
-          if [ ! -f "$current_inhibitors" ]; then
-            current_inhibitors="${empty}"
-          fi
-
-          new_inhibitors="$incoming/switch-inhibitors"
-          if [ ! -f "$new_inhibitors" ]; then
-            new_inhibitors="${empty}"
-          fi
-
-          diff="$(
-            ${jq} \
-              --raw-output \
-              --null-input \
-              --rawfile current "$current_inhibitors" \
-              --rawfile newgen "$new_inhibitors" \
-            '
-              ($current | fromjson) as $old |
-              ($newgen | fromjson) as $new |
-              $old |
-              to_entries |
-              map(
-                select(.key | in ($new)) |
-                select(.value != $new.[.key]) |
-                [ .key, ":", .value, "->", $new.[.key] ] | join(" ")
-              ) |
-              join("\n")
-            ' \
-          )"
-
-          if [ -n "$diff" ]; then
-            echo
-            echo "There are changes to critical components of the system:"
-            echo
-            echo "$diff"
-            echo
-            echo "Switching into this system is not recommended."
-            echo "You probably want to run 'nixos-rebuild boot' and reboot your system instead."
-            echo
-            echo "If you really want to switch into this configuration directly, then"
-            echo "you can set NIXOS_NO_CHECK=1 to ignore pre-switch checks."
-            echo
-            echo "WARNING: doing so might cause the switch to fail or your system to become unstable."
-            echo
-            exit 1
-          else
-            echo " done"
-          fi
-        '';
     };
 
     security =
diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/Cargo.lock b/pkgs/by-name/sw/switch-to-configuration-ng/Cargo.lock
index b74928259549..9586623427fa 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/Cargo.lock
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/Cargo.lock
@@ -540,6 +540,19 @@ dependencies = [
  "syn",
 ]
 
+[[package]]
+name = "serde_json"
+version = "1.0.157"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "debc07d7854b58dfc9e9b75c1ed833dbc8fa7e5a1458fc0c7e33d217567eb9cc"
+dependencies = [
+ "itoa",
+ "memchr",
+ "serde",
+ "serde_core",
+ "zmij",
+]
+
 [[package]]
 name = "sha2"
 version = "0.10.9"
@@ -576,6 +589,7 @@ dependencies = [
  "nix 0.31.1",
  "regex",
  "rust-ini",
+ "serde_json",
  "syslog",
 ]
 
@@ -843,3 +857,9 @@ name = "xml-rs"
 version = "0.8.28"
 source = "registry+https://github.com/rust-lang/crates.io-index"
 checksum = "3ae8337f8a065cfc972643663ea4279e04e7256de865aa66fe25cec5fb912d3f"
+
+[[package]]
+name = "zmij"
+version = "1.0.23"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "29666d0abbfad1e3dc4dcf6144730dd3a3ab225bbbdac83319345b1b44ccfc1b"
diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/Cargo.toml b/pkgs/by-name/sw/switch-to-configuration-ng/Cargo.toml
index eaf057efdab6..334047d3dd28 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/Cargo.toml
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/Cargo.toml
@@ -20,6 +20,7 @@ log = "0.4.21"
 nix = { version = "0.31.1", features = ["fs", "signal"] }
 regex = "1.12.3"
 rust-ini = { version = "0.21.3", features = ["inline-comment"] }
+serde_json = "1.0.157"
 syslog = "7.0.0"
 
 [build-dependencies]
diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
index e242ee56c796..29ae3fa2b642 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
@@ -4,8 +4,8 @@
 
 use std::{
     cell::RefCell,
-    collections::HashMap,
-    io::{BufRead, Read, Write},
+    collections::{BTreeMap, HashMap},
+    io::{BufRead, ErrorKind, Read, Write},
     os::unix::fs::{MetadataExt, PermissionsExt},
     os::unix::process::CommandExt,
     path::{Path, PathBuf},
@@ -230,6 +230,69 @@ fn parse_os_release() -> Result<HashMap<String, String>> {
     }))
 }
 
+fn read_inhibitors(toplevel: &Path) -> Result<BTreeMap<String, String>> {
+    let path = toplevel.join("switch-inhibitors");
+    let display = path.display();
+
+    let contents = match std::fs::read_to_string(&path) {
+        Ok(contents) => contents,
+        Err(error) if error.kind() == ErrorKind::NotFound => return Ok(BTreeMap::new()),
+        Err(error) => return Err(error).with_context(|| format!("Failed to read {display}")),
+    };
+
+    serde_json::from_str(&contents).with_context(|| format!("Failed to parse {display}"))
+}
+
+fn check_switch_inhibitors(
+    old_toplevel: &Path,
+    new_toplevel: &Path,
+    action: &Action,
+) -> Result<()> {
+    if matches!(action, Action::Boot | Action::DryActivate) {
+        let action: &str = action.into();
+        eprintln!("Not checking switch inhibitors (action = {action})");
+        return Ok(());
+    }
+
+    let old = read_inhibitors(old_toplevel)?;
+    let new = read_inhibitors(new_toplevel)?;
+
+    eprint!("Checking switch inhibitors...");
+
+    let diff = old
+        .iter()
+        .filter_map(|(key, old)| {
+            new.get(key)
+                .filter(|new| *new != old)
+                .map(|new| format!("{key} : {old} -> {new}"))
+        })
+        .collect::<Vec<_>>()
+        .join("\n");
+
+    if diff.is_empty() {
+        eprintln!(" done");
+        return Ok(());
+    }
+
+    eprintln!(
+        r#"
+There are changes to critical components of the system:
+
+{diff}
+
+Switching into this system is not recommended.
+You probably want to run 'nixos-rebuild boot' and reboot your system instead.
+
+If you really want to switch into this configuration directly, then
+you can set NIXOS_NO_CHECK=1 to ignore pre-switch checks.
+
+WARNING: doing so might cause the switch to fail or your system to become unstable.
+"#
+    );
+
+    std::process::exit(1);
+}
+
 fn do_pre_switch_check(command: &str, toplevel: &Path, action: &Action) -> Result<()> {
     let mut cmd_split = command.split_whitespace();
     let Some(argv0) = cmd_split.next() else {
@@ -1831,6 +1894,7 @@ fn do_system_switch(action: Action) -> anyhow::Result<()> {
         .unwrap_or_default()
         != "1"
     {
+        check_switch_inhibitors(&old_toplevel, &toplevel, action)?;
         do_pre_switch_check(&pre_switch_check, &toplevel, action)?;
         log::debug!("Done performing pre-switch checks");
     }
