From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] switch-to-configuration-ng: ignore units not explicitly written by NixOS
Date: Sun, 14 Sep 2025 21:07:54 +0000
Message-ID: <443001.patch.2d12aa1ddbaa@nixpkgs.nixlore.dev>
In-Reply-To: <443001@nixpkgs.nixlore.dev>
References: <443001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443001/commits/2d12aa1ddbaaa7dfd1f6c53a9c9f22fcd96faf45
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/src/main.rs                           | 46 ++++++++++++++-----
 1 file changed, 34 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
index 771aa243e055..f9247b0daeb8 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
@@ -201,6 +201,7 @@ fn required_env(var: &str) -> anyhow::Result<String> {
 struct UnitState {
     state: String,
     substate: String,
+    managed_by_nixos: bool,
 }
 
 // Asks the currently running systemd instance via dbus which units are active. Returns a hash
@@ -222,29 +223,44 @@ fn get_active_units(
                 active_state,
                 sub_state,
                 following,
-                _unit_path,
+                unit_path,
                 _job_id,
                 _job_type,
                 _job_path,
             )| {
+                let unit_managed_by_nixos = systemd_manager
+                    .connection
+                    .with_proxy(
+                        "org.freedesktop.systemd1",
+                        unit_path,
+                        Duration::from_millis(5000),
+                    )
+                    .get("org.freedesktop.systemd1.Unit", "FragmentPath")
+                    .map(|fragment_path: String| fragment_path.starts_with("/etc/systemd/system"))
+                    .unwrap_or_default();
+
                 if following.is_empty() && active_state != "inactive" {
-                    Some((id, active_state, sub_state))
+                    Some((id, active_state, sub_state, unit_managed_by_nixos))
                 } else {
                     None
                 }
             },
         )
-        .fold(HashMap::new(), |mut acc, (id, active_state, sub_state)| {
-            acc.insert(
-                id,
-                UnitState {
-                    state: active_state,
-                    substate: sub_state,
-                },
-            );
+        .fold(
+            HashMap::new(),
+            |mut acc, (id, active_state, sub_state, managed_by_nixos)| {
+                acc.insert(
+                    id,
+                    UnitState {
+                        state: active_state,
+                        substate: sub_state,
+                        managed_by_nixos,
+                    },
+                );
 
-            acc
-        }))
+                acc
+            },
+        ))
 }
 
 // This function takes a single ini file that specified systemd configuration like unit
@@ -1189,6 +1205,12 @@ won't take effect until you reboot the system.
         .context("Invalid regex for matching systemd unit names")?;
 
     for (unit, unit_state) in &current_active_units {
+        // Don't touch units not explicitly written by NixOS (e.g. units created by generators in
+        // /run/systemd/generator*)
+        if !unit_state.managed_by_nixos {
+            continue;
+        }
+
         let current_unit_file = Path::new("/etc/systemd/system").join(unit);
         let new_unit_file = toplevel.join("etc/systemd/system").join(unit);
 
