From: "DanCodes" <dan@dancodes.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] switch-to-configuration-ng: fix switching an automount to noauto
Date: Mon, 07 Dec 2026 15:35:22 +0000
Message-ID: <598806.patch.04a50a0c28df@nixpkgs.nixlore.dev>
In-Reply-To: <598806@nixpkgs.nixlore.dev>
References: <598806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598806/commits/04a50a0c28dfbf4ff1a0717036ede3cc27b46978
X-GitHub-Login: dan-online
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/switch-test.nix                    | 18 ++++++++++++++++++
 .../sw/switch-to-configuration-ng/src/main.rs  | 12 ++++++++----
 2 files changed, 26 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/switch-test.nix b/nixos/tests/switch-test.nix
index 0b3888ef779c..d5bee29ecb4c 100644
--- a/nixos/tests/switch-test.nix
+++ b/nixos/tests/switch-test.nix
@@ -138,6 +138,14 @@ in
               };
             };
 
+            automountNoauto.configuration = {
+              virtualisation.fileSystems."/testauto" = {
+                device = "tmpfs";
+                fsType = "tmpfs";
+                options = [ "noauto" ];
+              };
+            };
+
             swap.configuration.swapDevices = lib.mkVMOverride [
               {
                 device = "/swapfile";
@@ -1101,6 +1109,16 @@ in
           assert_lacks(out, "\nrestarting the following units:")
           assert_lacks(out, "\nstarting the following units:")
           assert_contains(out, "the following new units were started: testauto.automount\n")
+          # turn the automount into a noauto mount
+          out = switch_to_specialisation("${machine}", "automountNoauto")
+          assert_contains(out, "stopping the following units: testauto.automount\n")
+          assert_lacks(out, "reloading the following units:")
+          assert_lacks(out, "\nrestarting the following units:")
+          assert_lacks(out, "\nstarting the following units:")
+          assert_lacks(out, "the following new units were started:")
+          # and back into an automount
+          out = switch_to_specialisation("${machine}", "automount")
+          assert_contains(out, "the following new units were started: testauto.automount\n")
           # remove the automount
           out = switch_to_specialisation("${machine}", "")
           assert_contains(out, "stopping the following units: testauto.automount\n")
diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
index e242ee56c796..9be7a7cf5968 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
@@ -1019,8 +1019,8 @@ fn unit_is_active(conn: &LocalConnection, unit: &str) -> Result<bool> {
             "/org/freedesktop/systemd1",
             Duration::from_millis(5000),
         )
-        .get_unit(unit)
-        .with_context(|| format!("Failed to get unit {unit}"))?;
+        .load_unit(unit)
+        .with_context(|| format!("Failed to load unit {unit}"))?;
 
     let active_state: String = conn
         .with_proxy(
@@ -1029,7 +1029,7 @@ fn unit_is_active(conn: &LocalConnection, unit: &str) -> Result<bool> {
             Duration::from_millis(5000),
         )
         .get("org.freedesktop.systemd1.Unit", "ActiveState")
-        .with_context(|| format!("Failed to get ExecMainStatus for {unit}"))?;
+        .with_context(|| format!("Failed to get ActiveState for {unit}"))?;
 
     Ok(matches!(active_state.as_str(), "active" | "activating"))
 }
@@ -1988,7 +1988,11 @@ won't take effect until you reboot the system.
             } else if current_filesystem.options != new_filesystem.options {
                 // Mount options changes, so remount it.
                 units_to_reload.insert(mount_unit.clone(), ());
-                record_unit(RELOAD_LIST_FILE, &mount_unit)
+                record_unit(RELOAD_LIST_FILE, &mount_unit);
+                // The entry is no longer an automount, so stop the automount unit.
+                if current_is_automount && !new_filesystem.options.contains("x-systemd.automount") {
+                    units_to_stop.insert(automount_unit, ());
+                }
             }
         } else {
             // Filesystem entry disappeared, so unmount it. Stopping the automount unit also stops
