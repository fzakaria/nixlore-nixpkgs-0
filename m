From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] switch-to-configuration-ng: handle units loaded from outside /etc
Date: Mon, 30 Nov 2026 12:22:37 +0000
Message-ID: <595537.patch.8db0caee7429@nixpkgs.nixlore.dev>
In-Reply-To: <595537@nixpkgs.nixlore.dev>
References: <595537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595537/commits/8db0caee7429ed5c4de6603ea970c73a20ce3ca9
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix a subtle bug that I found while working on a VM test.
systemd adds the resolved path of every unit directory to its search
path. When a profile's share/systemd/user is a symlink into a single
store path, a unit symlink in /etc/systemd/user that resolves into that
store path is ignored as a self-alias, and systemd loads the unit from
the profile instead. Its FragmentPath is then outside /etc/systemd/user,
so stc skipped it and never restarted or stopped it.

This happens for any package that is the only one with user units in a
profile, which can happen for instance for VM tests.
---
 nixos/tests/switch-test.nix                   | 60 ++++++++++++++++++
 .../sw/switch-to-configuration-ng/src/main.rs | 61 ++++++++++++++-----
 2 files changed, 105 insertions(+), 16 deletions(-)

diff --git a/nixos/tests/switch-test.nix b/nixos/tests/switch-test.nix
index 0b3888ef779c..c05751302922 100644
--- a/nixos/tests/switch-test.nix
+++ b/nixos/tests/switch-test.nix
@@ -818,6 +818,48 @@ in
               systemd.user.services.migrated.restartIfChanged = false;
             };
 
+            # systemd adds the resolved path of every unit directory to its search
+            # path, so a profile whose share/systemd/user is a symlink adds that
+            # store path. A unit symlink in /etc/systemd/user that resolves to a file
+            # of the same name in such a directory is ignored as a self-alias.
+            # systemd then loads the unit from the profile, with a FragmentPath
+            # outside /etc/systemd/user. This happens for any package that is the
+            # only one with user units in a profile, since buildEnv then symlinks
+            # share/systemd/user to that package instead of creating a directory.
+            linkedUserUnit.configuration =
+              let
+                pkg = pkgs.stdenvNoCC.mkDerivation {
+                  name = "linked-user-unit";
+                  dontUnpack = true;
+                  installPhase = ''
+                    mkdir -p $out/lib/systemd/user
+                    cat > $out/lib/systemd/user/linked.service <<EOF
+                    [Service]
+                    Type=oneshot
+                    RemainAfterExit=true
+                    ExecStart=${pkgs.coreutils}/bin/true
+                    EOF
+                  '';
+                };
+              in
+              {
+                # /etc/systemd/user/linked.service -> $pkg/lib/systemd/user/linked.service,
+                # which resolves to $pkg/share/systemd/user/linked.service.
+                systemd.packages = [ pkg ];
+
+                # As the only package in this profile, buildEnv links share/systemd/user
+                # as a whole. The profile is in XDG_DATA_DIRS, so the search path now
+                # contains a directory that resolves to $pkg/share/systemd/user.
+                users.users.usertest.packages = [ pkg ];
+              };
+
+            # Adds a drop-in in /etc/systemd/user so the unit changes and stc has to
+            # stop and start it.
+            linkedUserUnitModified.configuration = {
+              imports = [ linkedUserUnit.configuration ];
+              systemd.user.services.linked.serviceConfig.X-Test = "1";
+            };
+
           }
           // forPart "basics" {
             no_inhibitors.configuration.system.switch.inhibitors = lib.mkForce { };
@@ -2042,5 +2084,23 @@ in
           user_systemctl("daemon-reload")
           user_systemctl("stop migrated.service")
           switch_to_specialisation("${machine}", "")
+
+      with subtest("user unit loaded from outside /etc/systemd/user"):
+          switch_to_specialisation("${machine}", "linkedUserUnit")
+          user_systemctl("start linked.service")
+
+          # systemd dropped the /etc link and loaded the unit from the profile.
+          assert_contains(
+              user_systemctl("show -p FragmentPath linked.service"),
+              "FragmentPath=/etc/profiles/per-user/usertest/share/systemd/user/linked.service",
+          )
+
+          # stc must still treat it as a NixOS-managed unit.
+          out = switch_to_specialisation("${machine}", "linkedUserUnitModified")
+          assert_contains(out, "stopping the following user units: linked.service")
+
+          out = switch_to_specialisation("${machine}", "")
+          assert_contains(out, "stopping the following user units: linked.service")
+          machine.fail(f"sudo -u usertest {user_env} systemctl --user is-active linked.service")
     '';
 }
diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
index e242ee56c796..402c52ef0da8 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
@@ -1129,8 +1129,42 @@ fn unit_file_state(unit_file: impl AsRef<Path>) -> Result<UnitFileState> {
     }
 }
 
+/// The path in `toplevel` that corresponds to `path` on the running system.
+/// /etc and /run/current-system point into the running toplevel, so paths
+/// under them are redirected into `toplevel`. Other paths are returned as is.
+fn path_in_toplevel(toplevel: &Path, path: &Path) -> PathBuf {
+    if let Ok(rest) = path.strip_prefix("/run/current-system") {
+        toplevel.join(rest)
+    } else if let Ok(rest) = path.strip_prefix("/etc") {
+        toplevel.join("etc").join(rest)
+    } else {
+        path.to_path_buf()
+    }
+}
+
+/// Whether systemd loaded the unit from its file in the scope's unit directory
+/// of `toplevel`. Usually the FragmentPath is in that directory. But when the
+/// unit file there is a symlink into a directory that is also on systemd's
+/// search path, systemd reports the FragmentPath in that other directory. So
+/// also accept a FragmentPath that resolves to the same file.
+fn loaded_from(fragment_path: &str, scope: UnitScope, toplevel: &Path) -> bool {
+    let fragment_path = Path::new(fragment_path);
+    if fragment_path.starts_with(scope.current_dir()) {
+        return true;
+    }
+    let Some(name) = fragment_path.file_name() else {
+        return false;
+    };
+    let unit_file = toplevel.join(scope.etc_dir()).join(name);
+    let fragment = path_in_toplevel(toplevel, fragment_path);
+    match (unit_file.canonicalize(), fragment.canonicalize()) {
+        (Ok(unit_file), Ok(fragment)) => unit_file == fragment,
+        _ => false,
+    }
+}
+
 /// Iterate over currently active units in the given scope, compare the unit
-/// file in `old_unit_dir` against the one in `new_unit_dir`, and populate the
+/// file in `old_toplevel` against the one in `new_unit_dir`, and populate the
 /// action maps accordingly.
 ///
 /// Units whose FragmentPath does not live under the scope's NixOS-managed
@@ -1138,14 +1172,14 @@ fn unit_file_state(unit_file: impl AsRef<Path>) -> Result<UnitFileState> {
 /// generated units and, for the user scope, units that are shadowed by files
 /// in the user's home directory (e.g. those managed by home-manager).
 ///
-/// `old_unit_dir` and `new_unit_dir` are taken explicitly rather than derived
+/// `old_toplevel` and `new_unit_dir` are taken explicitly rather than derived
 /// from the scope because by the time the user-scope child runs, /etc has
 /// already been switched to the new configuration, so the caller must supply
-/// a captured reference to the pre-switch unit directory.
+/// a captured reference to the pre-switch toplevel.
 fn collect_unit_changes(
     toplevel: &Path,
     scope: UnitScope,
-    old_unit_dir: &Path,
+    old_toplevel: &Path,
     new_unit_dir: &Path,
     current_active_units: &HashMap<String, UnitState>,
     units_to_stop: &mut HashMap<String, ()>,
@@ -1155,10 +1189,7 @@ fn collect_unit_changes(
     units_to_skip: &mut HashMap<String, ()>,
     units_to_filter: &mut HashMap<String, ()>,
 ) -> Result<()> {
-    let fragment_prefix = scope
-        .current_dir()
-        .to_str()
-        .expect("scope dir is valid UTF-8");
+    let old_unit_dir = &old_toplevel.join(scope.etc_dir());
     let start_list = scope.start_list_file();
     let reload_list = scope.reload_list_file();
 
@@ -1169,7 +1200,7 @@ fn collect_unit_changes(
         if !unit_state
             .proxy
             .get("org.freedesktop.systemd1.Unit", "FragmentPath")
-            .map(|fragment_path: String| fragment_path.starts_with(fragment_prefix))
+            .map(|fragment_path: String| loaded_from(&fragment_path, scope, old_toplevel))
             .unwrap_or_default()
         {
             continue;
@@ -1405,7 +1436,6 @@ fn do_user_switch(parent_exe: String) -> anyhow::Result<()> {
 
     let old_unit_dir = old_toplevel.join(scope.etc_dir());
     let new_unit_dir = toplevel.join(scope.etc_dir());
-    let fragment_dir = scope.current_dir();
 
     // Determine $XDG_CONFIG_HOME/systemd/user from the user manager's own
     // environment (we are spawned with env_clear()).
@@ -1460,12 +1490,11 @@ fn do_user_switch(parent_exe: String) -> anyhow::Result<()> {
             else {
                 return false;
             };
-            let fragment_parent = Path::new(&fragment_path).parent();
-
             // Already in /etc: handled by pass 1.
-            if fragment_parent == Some(fragment_dir) {
+            if loaded_from(&fragment_path, scope, &old_toplevel) {
                 return false;
             }
+            let fragment_parent = Path::new(&fragment_path).parent();
 
             // Loaded from ~/.config/systemd/user, which shadows /etc.
             if let Some(dir) = &user_config_unit_dir {
@@ -1483,7 +1512,7 @@ fn do_user_switch(parent_exe: String) -> anyhow::Result<()> {
     collect_unit_changes(
         &toplevel,
         scope,
-        &old_unit_dir,
+        &old_toplevel,
         &new_unit_dir,
         &current_active_units,
         &mut units_to_stop,
@@ -1642,7 +1671,7 @@ fn do_user_switch(parent_exe: String) -> anyhow::Result<()> {
                     let now_etc = unit_state
                         .proxy
                         .get("org.freedesktop.systemd1.Unit", "FragmentPath")
-                        .map(|p: String| Path::new(&p).parent() == Some(fragment_dir))
+                        .map(|p: String| loaded_from(&p, scope, &toplevel))
                         .unwrap_or(false);
                     if !now_etc {
                         // Still shadowed (or read error); leave it alone.
@@ -1939,7 +1968,7 @@ won't take effect until you reboot the system.
     collect_unit_changes(
         &toplevel,
         UnitScope::System,
-        UnitScope::System.current_dir(),
+        &old_toplevel,
         &toplevel.join(UnitScope::System.etc_dir()),
         &current_active_units,
         &mut units_to_stop,
