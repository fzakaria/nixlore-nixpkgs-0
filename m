From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] switch-to-configuration-ng: handle mount/automount changes more robustly
Date: Sat, 21 Feb 2026 07:05:31 +0000
Message-ID: <492685.patch.d580959fba73@nixpkgs.nixlore.dev>
In-Reply-To: <492685@nixpkgs.nixlore.dev>
References: <492685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492685/commits/d580959fba73eea114f848e64dfeca190f4d3924
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mount options changing for the same mountpoint means we perform a unit
reload as opposed to a unit restart. If a mount unit is not active (for
example, with a mount unit that is failing), then we need to start the
unit instead. Since we do some of the work that the fstab generator
already does, we parse /etc/fstab and derive mount unit names that we
should start ourselves. We cannot expect those units to be present in
/etc/systemd/system, however, which we currently do in order to
determine whether we should _not_ start the inactive unit.

(cherry picked from commit f36a79d39bb45102dc2f8179f046d6004fa9e0e0)
---
 nixos/tests/switch-test.nix                   | 17 ++++++
 .../src/src/main.rs                           | 60 ++++++++++---------
 2 files changed, 48 insertions(+), 29 deletions(-)

diff --git a/nixos/tests/switch-test.nix b/nixos/tests/switch-test.nix
index 3ff6dcbc4e02..c46745deb343 100644
--- a/nixos/tests/switch-test.nix
+++ b/nixos/tests/switch-test.nix
@@ -805,6 +805,14 @@ in
           assert_lacks(out, "\nrestarting the following units:")
           assert_lacks(out, "\nstarting the following units:")
           assert_contains(out, "the following new units were started: test.mount\n")
+          # we can start inactive mounts
+          machine.succeed("systemctl stop test.mount")
+          out = switch_to_specialisation("${machine}", "addedMount")
+          assert_lacks(out, "stopping the following units:")
+          assert_lacks(out, "NOT restarting the following changed units:")
+          assert_lacks(out, "\nrestarting the following units:")
+          assert_lacks(out, "\nstarting the following units:")
+          assert_contains(out, "the following new units were started: local-fs.target, test.mount\n")
           # modify the mountpoint's options
           out = switch_to_specialisation("${machine}", "addedMountOptsModified")
           assert_lacks(out, "stopping the following units:")
@@ -1408,6 +1416,15 @@ in
           switch_to_specialisation("${machine}", "mount")
           out = machine.succeed("mount | grep 'on /testmount'")
           assert_contains(out, "size=1024k")
+          # We can start inactive mounts
+          machine.succeed("systemctl stop testmount.mount")
+          out = switch_to_specialisation("${machine}", "mount")
+          assert_lacks(out, "stopping the following units:")
+          assert_lacks(out, "NOT restarting the following changed units:")
+          assert_lacks(out, "reloading the following units")
+          assert_lacks(out, "restarting the following units:")
+          assert_lacks(out, "starting the following units:")
+          assert_contains(out, "the following new units were started: testmount.mount\n")
           # Changing options reloads the unit
           out = switch_to_specialisation("${machine}", "mountOptionsModified")
           assert_lacks(out, "stopping the following units:")
diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
index f47421517dd0..3fcadad11001 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
@@ -825,16 +825,6 @@ fn parse_fstab(fstab: impl BufRead) -> (HashMap<String, Filesystem>, HashMap<Str
     (filesystems, swaps)
 }
 
-// Converts a path to the name of a systemd mount/automount unit that would be responsible for
-// mounting this path.
-fn path_to_unit_name(path: &str, is_automount: bool) -> String {
-    format!(
-        "{}.{}",
-        libsystemd::unit::escape_path(path),
-        if is_automount { "automount" } else { "mount" },
-    )
-}
-
 // Returns a HashMap containing the same contents as the passed in `units`, minus the units in
 // `units_to_filter`.
 fn filter_units(
@@ -1320,8 +1310,9 @@ won't take effect until you reboot the system.
 
     // Compare the previous and new fstab to figure out which filesystems need a remount or need to
     // be unmounted. New filesystems are mounted automatically by starting local-fs.target.
-    // FIXME: might be nicer if we generated units for all mounts; then we could unify this with
-    // the unit checking code above.
+    //
+    // TODO: We should probably not reimplement some of the logic of systemd-fstab-generator, and
+    // instead only consume and act upon the mount/automount units created from that generator.
     let (current_filesystems, current_swaps) = std::fs::read_to_string("/etc/fstab")
         .map(|fstab| parse_fstab(std::io::Cursor::new(fstab)))
         .unwrap_or_default();
@@ -1330,10 +1321,10 @@ won't take effect until you reboot the system.
         .unwrap_or_default();
 
     for (mountpoint, current_filesystem) in current_filesystems {
-        let is_automount = current_filesystem.options.contains("x-systemd.automount");
+        let current_is_automount = current_filesystem.options.contains("x-systemd.automount");
+        let mount_unit = format!("{}.mount", libsystemd::unit::escape_path(&mountpoint));
+        let automount_unit = format!("{}.automount", libsystemd::unit::escape_path(&mountpoint));
 
-        // Use current version of systemctl binary before daemon is reexeced.
-        let unit = path_to_unit_name(&mountpoint, is_automount);
         if let Some(new_filesystem) = new_filesystems.get(&mountpoint) {
             if current_filesystem.fs_type != new_filesystem.fs_type
                 || current_filesystem.device != new_filesystem.device
@@ -1341,25 +1332,30 @@ won't take effect until you reboot the system.
                 if matches!(mountpoint.as_str(), "/" | "/nix") {
                     if current_filesystem.options != new_filesystem.options {
                         // Mount options changes, so remount it.
-                        units_to_reload.insert(unit.to_string(), ());
-                        record_unit(RELOAD_LIST_FILE, &unit)
+                        units_to_reload.insert(mount_unit.to_string(), ());
+                        record_unit(RELOAD_LIST_FILE, &mount_unit)
                     } else {
                         // Don't unmount / or /nix if the device changed
-                        units_to_skip.insert(unit, ());
+                        units_to_skip.insert(mount_unit, ());
                     }
                 } else {
                     // Filesystem type or device changed, so unmount and mount it.
-                    units_to_restart.insert(unit.to_string(), ());
-                    record_unit(RESTART_LIST_FILE, &unit);
+                    units_to_restart.insert(mount_unit.to_string(), ());
+                    record_unit(RESTART_LIST_FILE, &mount_unit);
                 }
             } else if current_filesystem.options != new_filesystem.options {
                 // Mount options changes, so remount it.
-                units_to_reload.insert(unit.to_string(), ());
-                record_unit(RELOAD_LIST_FILE, &unit)
+                units_to_reload.insert(mount_unit.clone(), ());
+                record_unit(RELOAD_LIST_FILE, &mount_unit)
             }
         } else {
-            // Filesystem entry disappeared, so unmount it.
-            units_to_stop.insert(unit, ());
+            // Filesystem entry disappeared, so unmount it. Stopping the automount unit also stops
+            // the mount unit.
+            if current_is_automount {
+                units_to_stop.insert(automount_unit, ());
+            } else {
+                units_to_stop.insert(mount_unit, ());
+            }
         }
     }
 
@@ -1793,17 +1789,23 @@ won't take effect until you reboot the system.
     if !units_to_reload.is_empty() {
         for (unit, _) in units_to_reload.clone() {
             if !unit_is_active(&dbus_conn, &unit)? {
-                // Figure out if we need to start the unit
-                let unit_info = parse_unit(
+                // Figure out if we need to start the unit. We skip units that are not found in the
+                // NixOS-managed /etc/systemd/system directory (e.g. mount units that are generated
+                // from /etc/fstab).
+                if parse_unit(
                     toplevel.join("etc/systemd/system").join(&unit).as_path(),
                     toplevel.join("etc/systemd/system").join(&unit).as_path(),
-                )?;
-                if !parse_systemd_bool(Some(&unit_info), "Unit", "RefuseManualStart", false)
-                    || parse_systemd_bool(Some(&unit_info), "Unit", "X-OnlyManualStart", false)
+                )
+                .map(|unit_info| {
+                    !parse_systemd_bool(Some(&unit_info), "Unit", "RefuseManualStart", false)
+                        || parse_systemd_bool(Some(&unit_info), "Unit", "X-OnlyManualStart", false)
+                })
+                .unwrap_or_default()
                 {
                     units_to_start.insert(unit.clone(), ());
                     record_unit(START_LIST_FILE, &unit);
                 }
+
                 // Don't reload the unit, reloading would fail
                 units_to_reload.remove(&unit);
                 unrecord_unit(RELOAD_LIST_FILE, &unit);
