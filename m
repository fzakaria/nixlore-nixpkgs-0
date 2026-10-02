From: "heki" <186204649+ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] switch-to-configuration-ng: stop masked user units, don't restart them
Date: Fri, 02 Oct 2026 15:07:05 +0000
Message-ID: <569481.patch.dee228f0ba9c@nixpkgs.nixlore.dev>
In-Reply-To: <569481@nixpkgs.nixlore.dev>
References: <569481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569481/commits/dee228f0ba9c2ef359995373f40589ec2fcb507f
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Masking a running user unit that is not loaded from /etc, for example
with `systemd.user.services.foo.enable = false` for a unit that a
package ships in share/systemd/user, made the switch fail with exit
code 4:

    restarting (post-activation) the following user units: foo.service
    Failed to restart user unit foo.service: Unit foo.service is masked.
    warning: user activation for alice failed

The user-unit migration took the new /etc/systemd/user/foo.service, a
link to /dev/null, for a definition to migrate to, because
Path::exists() follows the link. After the reload the unit reports a
FragmentPath in /etc, and parsing /dev/null gives no X-* directives,
so the second pass restarted it. A unit that the previous manager had
already stopped was started instead, which fails the same way.

A mask is not a definition to migrate to:

- A unit running from a lower-priority search-path entry is stopped in
  the first pass, before the reload, like a unit removed from /etc, so
  its ExecStop still runs. X-StopOnRemoval is honoured.
- A unit shadowed by ~/.config whose copy the per-user activation
  removes is stopped in the second pass if it still runs, and left
  alone if the previous manager already stopped it.

The switch test covers these cases, and X-StopOnRemoval=false.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/tests/switch-test.nix                   | 129 ++++++++++++++++++
 .../sw/switch-to-configuration-ng/src/main.rs |  94 +++++++++----
 2 files changed, 199 insertions(+), 24 deletions(-)

diff --git a/nixos/tests/switch-test.nix b/nixos/tests/switch-test.nix
index db96ce42d35b..14fc9af41759 100644
--- a/nixos/tests/switch-test.nix
+++ b/nixos/tests/switch-test.nix
@@ -818,6 +818,38 @@ in
               systemd.user.services.migrated.restartIfChanged = false;
             };
 
+            # A unit that NixOS masks without defining it otherwise, so
+            # /etc/systemd/user/masked.service is a link to /dev/null. The
+            # running copy comes from another search-path entry.
+            userServiceMasked.configuration = {
+              systemd.user.services.masked.enable = false;
+            };
+
+            # As above, but the running copy was in ~/.config/systemd/user, and
+            # the per-user activation removes it and stops the unit (mimicking
+            # home-manager/sd-switch dropping it).
+            userServiceMaskedFromHome.configuration = {
+              imports = [ userServiceMasked.configuration ];
+              system.userActivationScripts.fakeSdSwitch = ''
+                if [ -e "$HOME/.config/systemd/user/masked.service" ]; then
+                  rm -f "$HOME/.config/systemd/user/masked.service"
+                  ${pkgs.systemd}/bin/systemctl --user daemon-reload
+                  ${pkgs.systemd}/bin/systemctl --user stop masked.service || true
+                fi
+              '';
+            };
+
+            # As above, but the previous manager leaves the unit running.
+            userServiceMaskedFromHomeNoStop.configuration = {
+              imports = [ userServiceMasked.configuration ];
+              system.userActivationScripts.fakeSdSwitch = ''
+                if [ -e "$HOME/.config/systemd/user/masked.service" ]; then
+                  rm -f "$HOME/.config/systemd/user/masked.service"
+                  ${pkgs.systemd}/bin/systemctl --user daemon-reload
+                fi
+              '';
+            };
+
           }
           // forPart "basics" {
             no_inhibitors.configuration.system.switch.inhibitors = lib.mkForce { };
@@ -905,6 +937,29 @@ in
         RemainAfterExit=true
         ExecStart=${pkgs.runtimeShell} -c 'echo data > %t/migrated-owner'
       '';
+
+      # Unit file for the userServiceMasked* specialisations, placed in
+      # ~/.local/share/systemd/user or ~/.config/systemd/user. ExecStop
+      # records whether the unit was stopped with this definition.
+      maskedUnit = pkgs.writeText "masked.service" ''
+        [Service]
+        Type=oneshot
+        RemainAfterExit=true
+        ExecStart=${pkgs.runtimeShell} -c 'echo started > %t/masked-state'
+        ExecStop=${pkgs.runtimeShell} -c 'echo stopped > %t/masked-state'
+      '';
+
+      # As above, but the mask must not stop it.
+      maskedUnitNoStopOnRemoval = pkgs.writeText "masked.service" ''
+        [Unit]
+        X-StopOnRemoval=false
+
+        [Service]
+        Type=oneshot
+        RemainAfterExit=true
+        ExecStart=${pkgs.runtimeShell} -c 'echo started > %t/masked-state'
+        ExecStop=${pkgs.runtimeShell} -c 'echo stopped > %t/masked-state'
+      '';
     in
     # python
     ''
@@ -2042,5 +2097,79 @@ in
           user_systemctl("daemon-reload")
           user_systemctl("stop migrated.service")
           switch_to_specialisation("${machine}", "")
+
+          # Masking a running unit that comes from a lower-priority search-path
+          # entry ($XDG_DATA_HOME here, standing in for a package's
+          # share/systemd/user) only gives /etc a link to /dev/null. That is
+          # not a definition to migrate to: the unit must be stopped before the
+          # reload, while its ExecStop still exists, and never restarted.
+          machine.succeed(
+              "sudo -u usertest mkdir -p ~usertest/.local/share/systemd/user",
+              "sudo -u usertest cp ${maskedUnit} ~usertest/.local/share/systemd/user/masked.service",
+          )
+          user_systemctl("daemon-reload")
+          user_systemctl("start masked.service")
+          out = machine.succeed(f"sudo -u usertest {user_env} cat /run/user/1001/masked-state")
+          assert_contains(out, "started")
+          out = switch_to_specialisation("${machine}", "userServiceMasked")
+          assert_contains(out, "stopping the following user units: masked.service")
+          assert_lacks(out, "(post-activation) the following user units: masked.service")
+          machine.fail(f"sudo -u usertest {user_env} systemctl --user is-active masked.service")
+          out = user_systemctl("show -p LoadState masked.service")
+          assert_contains(out, "LoadState=masked")
+          out = machine.succeed(f"sudo -u usertest {user_env} cat /run/user/1001/masked-state")
+          assert_contains(out, "stopped")
+          # Switching again must not touch the stopped, masked unit.
+          out = switch_to_specialisation("${machine}", "userServiceMasked")
+          assert_lacks(out, "masked.service")
+          machine.succeed("sudo -u usertest rm -rf ~usertest/.local/share/systemd")
+          switch_to_specialisation("${machine}", "")
+
+          # X-StopOnRemoval=false keeps it running, as for a unit removed
+          # from /etc.
+          machine.succeed(
+              "sudo -u usertest mkdir -p ~usertest/.local/share/systemd/user",
+              "sudo -u usertest cp ${maskedUnitNoStopOnRemoval} ~usertest/.local/share/systemd/user/masked.service",
+          )
+          user_systemctl("daemon-reload")
+          user_systemctl("start masked.service")
+          out = switch_to_specialisation("${machine}", "userServiceMasked")
+          assert_lacks(out, "masked.service")
+          user_systemctl("is-active masked.service")
+          out = user_systemctl("show -p LoadState masked.service")
+          assert_contains(out, "LoadState=masked")
+          user_systemctl("stop masked.service")
+          machine.succeed("sudo -u usertest rm -rf ~usertest/.local/share/systemd")
+          switch_to_specialisation("${machine}", "")
+
+          # The same mask while a copy in ~/.config shadows /etc, and the
+          # per-user activation removes that copy.
+          def seed_masked_home_unit():
+              machine.succeed(
+                  "sudo -u usertest mkdir -p ~usertest/.config/systemd/user",
+                  "sudo -u usertest cp ${maskedUnit} ~usertest/.config/systemd/user/masked.service",
+              )
+              user_systemctl("daemon-reload")
+              user_systemctl("start masked.service")
+              out = user_systemctl("show -p FragmentPath masked.service")
+              assert_contains(out, "/.config/systemd/user/masked.service")
+
+          # The previous manager stopped it: pass 2 must not start it.
+          seed_masked_home_unit()
+          out = switch_to_specialisation("${machine}", "userServiceMaskedFromHome")
+          assert_lacks(out, "masked.service")
+          machine.fail(f"sudo -u usertest {user_env} systemctl --user is-active masked.service")
+          out = user_systemctl("show -p LoadState masked.service")
+          assert_contains(out, "LoadState=masked")
+          switch_to_specialisation("${machine}", "")
+
+          # The previous manager left it running: pass 2 must stop it.
+          seed_masked_home_unit()
+          out = switch_to_specialisation("${machine}", "userServiceMaskedFromHomeNoStop")
+          assert_contains(out, "stopping (post-activation) the following user units: masked.service")
+          machine.fail(f"sudo -u usertest {user_env} systemctl --user is-active masked.service")
+          out = user_systemctl("show -p LoadState masked.service")
+          assert_contains(out, "LoadState=masked")
+          switch_to_specialisation("${machine}", "")
     '';
 }
diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
index e242ee56c796..c1042a6d0b0c 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
@@ -977,6 +977,8 @@ enum MigrationAction {
     Reload,
     Restart,
     Start,
+    /// Only for a unit whose /etc entry is a mask.
+    Stop,
 }
 
 impl MigrationAction {
@@ -1450,35 +1452,60 @@ fn do_user_switch(parent_exe: String) -> anyhow::Result<()> {
     //     /etc outranks these, so only act when /etc is gaining the unit;
     //     if the previous generation already had it, leave it alone.
     // Pass 2's `now_etc` check verifies /etc actually won before acting.
-    let migration_candidates: Vec<String> = current_active_units
-        .iter()
-        .filter(|(unit, _)| new_unit_dir.join(unit).exists())
-        .filter(|(unit, unit_state)| {
-            let Ok(fragment_path) = unit_state
-                .proxy
-                .get::<String>("org.freedesktop.systemd1.Unit", "FragmentPath")
-            else {
-                return false;
-            };
-            let fragment_parent = Path::new(&fragment_path).parent();
+    //
+    // A mask (a link to /dev/null) is not a definition to migrate to. In the
+    // second case it takes effect at the reload below, so the unit is stopped
+    // here instead, like a unit removed from /etc, while ExecStop still runs
+    // with the definition it was started with. Pass 2 handles the first case.
+    let mut migration_candidates = Vec::new();
+    for (unit, unit_state) in &current_active_units {
+        let new_unit_state = match unit_file_state(new_unit_dir.join(unit)) {
+            Ok(UnitFileState::Missing) => continue,
+            Ok(state) => state,
+            Err(err) => {
+                log::debug!("Skipping {unit}: {err:#}");
+                continue;
+            }
+        };
+
+        let Ok(fragment_path) = unit_state
+            .proxy
+            .get::<String>("org.freedesktop.systemd1.Unit", "FragmentPath")
+        else {
+            continue;
+        };
+        let fragment_parent = Path::new(&fragment_path).parent();
+
+        // Already in /etc: handled by pass 1.
+        if fragment_parent == Some(fragment_dir) {
+            continue;
+        }
 
-            // Already in /etc: handled by pass 1.
-            if fragment_parent == Some(fragment_dir) {
-                return false;
+        // Loaded from ~/.config/systemd/user, which shadows /etc.
+        let shadowed = user_config_unit_dir
+            .as_deref()
+            .is_some_and(|dir| fragment_parent == Some(dir));
+
+        if !shadowed {
+            // Elsewhere: only act if /etc is gaining the unit this switch.
+            if old_unit_dir.join(unit).exists() {
+                continue;
             }
 
-            // Loaded from ~/.config/systemd/user, which shadows /etc.
-            if let Some(dir) = &user_config_unit_dir {
-                if fragment_parent == Some(dir.as_path()) {
-                    return true;
+            if new_unit_state == UnitFileState::Masked {
+                let fragment_path = Path::new(&fragment_path);
+                let stop_on_removal = parse_unit(fragment_path, fragment_path)
+                    .map(|info| parse_systemd_bool(Some(&info), "Unit", "X-StopOnRemoval", true))
+                    .unwrap_or(true);
+                if stop_on_removal {
+                    units_to_stop.insert(unit.clone(), ());
                 }
+                continue;
             }
+        }
 
-            // Elsewhere: only act if /etc is gaining the unit this switch.
-            !old_unit_dir.join(unit).exists()
-        })
-        .map(|(unit, _)| unit.clone())
-        .collect();
+        migration_candidates.push(unit.clone());
+    }
 
     collect_unit_changes(
         &toplevel,
@@ -1625,6 +1652,7 @@ fn do_user_switch(parent_exe: String) -> anyhow::Result<()> {
 
         let active_after = get_active_units(&systemd)?;
 
+        let mut to_stop = HashMap::new();
         let mut to_reload = HashMap::new();
         let mut to_restart = HashMap::new();
         let mut to_start = HashMap::new();
@@ -1634,6 +1662,9 @@ fn do_user_switch(parent_exe: String) -> anyhow::Result<()> {
             // Honour X-* directives so reloadIfChanged/restartIfChanged hold.
             let new_unit_file = new_unit_dir.join(unit);
             let new_unit_info = parse_unit(&new_unit_file, &new_unit_file)?;
+            // A mask leaves no definition to migrate to: stop the unit if it
+            // still runs, and never start it.
+            let masked = unit_file_state(&new_unit_file)? == UnitFileState::Masked;
 
             let action = match active_after.get(unit) {
                 Some(unit_state) => {
@@ -1648,13 +1679,20 @@ fn do_user_switch(parent_exe: String) -> anyhow::Result<()> {
                         // Still shadowed (or read error); leave it alone.
                         continue;
                     }
-                    MigrationAction::for_active_unit(unit, &new_unit_info)
+                    if masked {
+                        MigrationAction::Stop
+                    } else {
+                        MigrationAction::for_active_unit(unit, &new_unit_info)
+                    }
                 }
+                // Stopped by the previous manager, and masked now.
+                None if masked => continue,
                 // Stopped by the previous manager; start the /etc copy.
                 None => MigrationAction::for_stopped_unit(&new_unit_info),
             };
             match action {
                 MigrationAction::Skip => to_skip.insert(unit.clone(), ()),
+                MigrationAction::Stop => to_stop.insert(unit.clone(), ()),
                 MigrationAction::Reload => to_reload.insert(unit.clone(), ()),
                 MigrationAction::Restart => to_restart.insert(unit.clone(), ()),
                 MigrationAction::Start => to_start.insert(unit.clone(), ()),
@@ -1673,6 +1711,14 @@ fn do_user_switch(parent_exe: String) -> anyhow::Result<()> {
             print_units("NOT restarting (post-activation)", &to_skip);
         }
 
+        print_units("stopping (post-activation)", &to_stop);
+        for unit in to_stop.keys() {
+            if let Ok(job_path) = systemd.stop_unit(unit, "replace") {
+                submitted_jobs.borrow_mut().insert(job_path, Job::Stop);
+            }
+        }
+        block_on_jobs(&dbus_conn, &submitted_jobs)?;
+
         print_units("reloading (post-activation)", &to_reload);
         for unit in to_reload.keys() {
             match systemd.reload_unit(unit, "replace") {
