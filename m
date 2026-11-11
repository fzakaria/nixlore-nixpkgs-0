From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] switch-to-configuration-ng: use EnqueueUnitJobMany() for units
Date: Wed, 11 Nov 2026 13:44:05 +0000
Message-ID: <586729.patch.855d12968c3a@nixpkgs.nixlore.dev>
In-Reply-To: <586729@nixpkgs.nixlore.dev>
References: <586729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586729/commits/855d12968c3a14a21a8c0c217428a98b411639c1
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New feature in systemd 262 that enables to put all jobs from a DBus call
into the same transaction. This makes sure that Before=/After= actually
have an effect on systemd units being stopped/started or restarted
within switch-to-configuration-ng.

This is particularly important when having services with a long
stop-time, e.g. gitlab-runner.service with graceful shutdown enabled,
i.e. awaiting CI jobs to finish before restarting. With the current
implementation it's not guaranteed that all changed jobs end up in the
same transaction and thus using After= to keep jobs alive until
gitlab-runner.service stops doesn't always work.

The implementation falls back to the old approach on two cases:

* an UnknownMethod error such that an upgrade path from <262 is
  kept open. I decided against writing an upgrade test for this
  as we'd effectively have to maintain two systemd major releases
  in-tree for that.

* a TransactionOrderIsCyclic error to make sure we don't end up with a
  lot of stopped services. My understanding is that systemd is unable to
  merge stuff into a single transaction with a cycle. I added a
  test-case that makes sure that services unaffected by a cycle are
  started individually, trying to get a somewhat functional system that
  can be recovered then.
---
 nixos/tests/activation/template-dropin.nix    |   2 +-
 nixos/tests/switch-test.nix                   |  59 +++
 .../sw/switch-to-configuration-ng/src/main.rs | 443 +++++++++++++-----
 3 files changed, 386 insertions(+), 118 deletions(-)

diff --git a/nixos/tests/activation/template-dropin.nix b/nixos/tests/activation/template-dropin.nix
index b4c3de4a29c6..cba79dc171d4 100644
--- a/nixos/tests/activation/template-dropin.nix
+++ b/nixos/tests/activation/template-dropin.nix
@@ -77,7 +77,7 @@
           assert not found_manual_stop, "switch-to-configuration wants to stop the manual instance!"
 
       with subtest("Perform the actual switch and verify system state"):
-          machine.succeed(f"{new_gen}/bin/switch-to-configuration switch")
+          machine.succeed(f"{new_gen}/bin/switch-to-configuration switch >&2")
 
           # The managed instance should be dead
           machine.fail(f"systemctl is-active {managed_unit}")
diff --git a/nixos/tests/switch-test.nix b/nixos/tests/switch-test.nix
index db96ce42d35b..4f821c08dc33 100644
--- a/nixos/tests/switch-test.nix
+++ b/nixos/tests/switch-test.nix
@@ -509,6 +509,45 @@ in
 
           }
           // forPart "units" rec {
+            cycle0.configuration = {
+              systemd.services.openssh = {
+                wantedBy = [ "multi-user.target" ];
+                path = [ pkgs.coreutils ];
+                script = "while :; do echo important to be running after a switch; sleep 1; done";
+              };
+              systemd.services.a = {
+                wantedBy = [ "multi-user.target" ];
+                path = [ pkgs.coreutils ];
+                script = "while :; do echo hi; sleep 1; done";
+              };
+              systemd.services.b = {
+                wantedBy = [ "multi-user.target" ];
+                path = [ pkgs.coreutils ];
+                script = "while :; do echo hi; sleep 1; done";
+              };
+            };
+            cycle.configuration = {
+              systemd.services.openssh = {
+                wantedBy = [ "multi-user.target" ];
+                path = [ pkgs.coreutils ];
+                script = "while :; do echo important to be running after a switch with change; sleep 1; done";
+              };
+              systemd.services.a = {
+                wantedBy = [ "multi-user.target" ];
+                after = [ "b.service" ];
+                requires = [ "b.service" ];
+                path = [ pkgs.coreutils ];
+                script = "while :; do echo hi; sleep 1; done";
+              };
+              systemd.services.b = {
+                wantedBy = [ "multi-user.target" ];
+                after = [ "a.service" ];
+                requires = [ "a.service" ];
+                path = [ pkgs.coreutils ];
+                script = "while :; do echo hi; sleep 1; done";
+              };
+            };
+
             simple-socket.configuration = {
               systemd.services.socket-activated = {
                 description = "A socket-activated service";
@@ -1595,6 +1634,26 @@ in
     + scriptForPart "units" ''
       switch_to_specialisation("${machine}", "")
 
+      with subtest("cycle"):
+          with subtest("switch to problematic config"):
+              out = switch_to_specialisation("${machine}", "cycle0")
+              t.assertIn("the following new units were started: a.service, b.service", out)
+              machine.wait_for_unit("b.service")
+              out = switch_to_specialisation("${machine}", "cycle", fail=True)
+              t.assertIn("Trying to start individually", out)
+              t.assertIn("Failed to start system units: Transaction order is cyclic. See system logs for details.", out)
+              t.assertIn("stopping the following units: a.service, b.service, openssh.service", out)
+              machine.wait_for_unit("openssh.service")
+              machine.require_unit_state("a.service", "inactive")
+              machine.require_unit_state("b.service", "inactive")
+
+          with subtest("switch from problematic config"):
+              out = switch_to_specialisation("${machine}", "cycle0")
+              t.assertIn("the following new units were started: a.service, b.service", out)
+              machine.wait_for_unit("openssh.service")
+              machine.wait_for_unit("a.service")
+              machine.wait_for_unit("b.service")
+
       with subtest("socket-activated services"):
           # Socket-activated services don't get started, just the socket
           machine.fail("[ -S /run/test.sock ]")
diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
index e242ee56c796..b351c8190f0f 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
@@ -5,9 +5,12 @@
 use std::{
     cell::RefCell,
     collections::HashMap,
+    fmt::Display,
     io::{BufRead, Read, Write},
-    os::unix::fs::{MetadataExt, PermissionsExt},
-    os::unix::process::CommandExt,
+    os::unix::{
+        fs::{MetadataExt, PermissionsExt},
+        process::CommandExt,
+    },
     path::{Path, PathBuf},
     rc::Rc,
     str::FromStr,
@@ -152,6 +155,15 @@ enum UnitScope {
     User,
 }
 
+impl Display for UnitScope {
+    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
+        match self {
+            Self::User => write!(f, "user"),
+            Self::System => write!(f, "system"),
+        }
+    }
+}
+
 impl UnitScope {
     /// Path relative to a toplevel (or to /) where this scope's NixOS-managed
     /// unit files live.
@@ -1036,7 +1048,7 @@ fn unit_is_active(conn: &LocalConnection, unit: &str) -> Result<bool> {
 
 static ACTION: OnceLock<Action> = OnceLock::new();
 
-#[derive(Debug)]
+#[derive(Debug, PartialEq, Clone)]
 enum Job {
     Start,
     Restart,
@@ -1059,6 +1071,30 @@ impl std::fmt::Display for Job {
     }
 }
 
+impl Job {
+    fn execute<'dbus>(
+        &self,
+        systemd: &Proxy<'_, &LocalConnection>,
+        unit: &str,
+    ) -> Result<dbus::Path<'dbus>, dbus::Error> {
+        match self {
+            Job::Stop => systemd.stop_unit(unit, "replace"),
+            Job::Start => systemd.start_unit(unit, "replace"),
+            Job::Restart => systemd.restart_unit(unit, "replace"),
+            Job::Reload => systemd.reload_unit(unit, "replace"),
+        }
+    }
+
+    fn required_unit_props(&self) -> Vec<&str> {
+        match self {
+            Job::Start => vec!["CanStart"],
+            Job::Restart => vec!["CanStop", "CanStart"],
+            Job::Reload => vec!["CanReload"],
+            Job::Stop => vec!["CanStop"],
+        }
+    }
+}
+
 fn systemd1_proxy(conn: &LocalConnection) -> Proxy<'_, &LocalConnection> {
     conn.with_proxy(
         "org.freedesktop.systemd1",
@@ -1524,11 +1560,15 @@ fn do_user_switch(parent_exe: String) -> anyhow::Result<()> {
 
     // Stop units before reexec so that ExecStop runs with the old definition.
     print_units("stopping", &units_to_stop);
-    for unit in units_to_stop.keys() {
-        if let Ok(job_path) = systemd.stop_unit(unit, "replace") {
-            submitted_jobs.borrow_mut().insert(job_path, Job::Stop);
-        }
-    }
+    try_enqueue_many_units(
+        &systemd,
+        &dbus_conn,
+        Job::Stop,
+        units_to_stop.keys().map(|x| &**x).collect::<Vec<_>>(),
+        submitted_jobs.clone(),
+        &mut Some(&mut exit_code),
+        UnitScope::User,
+    )?;
     block_on_jobs(&dbus_conn, &submitted_jobs)?;
 
     if !units_to_skip.is_empty() {
@@ -1544,50 +1584,44 @@ fn do_user_switch(parent_exe: String) -> anyhow::Result<()> {
     _ = systemd.reload();
 
     print_units("reloading", &units_to_reload);
-    for unit in units_to_reload.keys() {
-        match systemd.reload_unit(unit, "replace") {
-            Ok(job_path) => {
-                submitted_jobs.borrow_mut().insert(job_path, Job::Reload);
-            }
-            Err(err) => {
-                eprintln!("Failed to reload user unit {unit}: {err}");
-                exit_code = 4;
-            }
-        }
-    }
+    try_enqueue_many_units(
+        &systemd,
+        &dbus_conn,
+        Job::Reload,
+        units_to_reload.keys().map(|x| &**x).collect::<Vec<_>>(),
+        submitted_jobs.clone(),
+        &mut Some(&mut exit_code),
+        UnitScope::User,
+    )?;
     block_on_jobs(&dbus_conn, &submitted_jobs)?;
     remove_file_if_exists(&reload_list)
         .with_context(|| format!("Failed to remove {}", reload_list.display()))?;
 
     print_units("restarting", &units_to_restart);
-    for unit in units_to_restart.keys() {
-        match systemd.restart_unit(unit, "replace") {
-            Ok(job_path) => {
-                submitted_jobs.borrow_mut().insert(job_path, Job::Restart);
-            }
-            Err(err) => {
-                eprintln!("Failed to restart user unit {unit}: {err}");
-                exit_code = 4;
-            }
-        }
-    }
+    try_enqueue_many_units(
+        &systemd,
+        &dbus_conn,
+        Job::Restart,
+        units_to_restart.keys().map(|x| &**x).collect::<Vec<_>>(),
+        submitted_jobs.clone(),
+        &mut Some(&mut exit_code),
+        UnitScope::User,
+    )?;
     block_on_jobs(&dbus_conn, &submitted_jobs)?;
     remove_file_if_exists(&restart_list)
         .with_context(|| format!("Failed to remove {}", restart_list.display()))?;
 
     let start_filtered = filter_units(&units_to_filter, &units_to_start);
     print_units("starting", &start_filtered);
-    for unit in units_to_start.keys() {
-        match systemd.start_unit(unit, "replace") {
-            Ok(job_path) => {
-                submitted_jobs.borrow_mut().insert(job_path, Job::Start);
-            }
-            Err(err) => {
-                eprintln!("Failed to start user unit {unit}: {err}");
-                exit_code = 4;
-            }
-        }
-    }
+    try_enqueue_many_units(
+        &systemd,
+        &dbus_conn,
+        Job::Start,
+        units_to_start.keys().map(|x| &**x).collect::<Vec<_>>(),
+        submitted_jobs.clone(),
+        &mut Some(&mut exit_code),
+        UnitScope::User,
+    )?;
     block_on_jobs(&dbus_conn, &submitted_jobs)?;
     remove_file_if_exists(&start_list)
         .with_context(|| format!("Failed to remove {}", start_list.display()))?;
@@ -1674,46 +1708,40 @@ fn do_user_switch(parent_exe: String) -> anyhow::Result<()> {
         }
 
         print_units("reloading (post-activation)", &to_reload);
-        for unit in to_reload.keys() {
-            match systemd.reload_unit(unit, "replace") {
-                Ok(job_path) => {
-                    submitted_jobs.borrow_mut().insert(job_path, Job::Reload);
-                }
-                Err(err) => {
-                    eprintln!("Failed to reload user unit {unit}: {err}");
-                    exit_code = 4;
-                }
-            }
-        }
+        try_enqueue_many_units(
+            &systemd,
+            &dbus_conn,
+            Job::Reload,
+            to_reload.keys().map(|x| &**x).collect::<Vec<_>>(),
+            submitted_jobs.clone(),
+            &mut Some(&mut exit_code),
+            UnitScope::User,
+        )?;
         block_on_jobs(&dbus_conn, &submitted_jobs)?;
 
         print_units("restarting (post-activation)", &to_restart);
-        for unit in to_restart.keys() {
-            match systemd.restart_unit(unit, "replace") {
-                Ok(job_path) => {
-                    submitted_jobs.borrow_mut().insert(job_path, Job::Restart);
-                }
-                Err(err) => {
-                    eprintln!("Failed to restart user unit {unit}: {err}");
-                    exit_code = 4;
-                }
-            }
-        }
+        try_enqueue_many_units(
+            &systemd,
+            &dbus_conn,
+            Job::Restart,
+            to_restart.keys().map(|x| &**x).collect::<Vec<_>>(),
+            submitted_jobs.clone(),
+            &mut Some(&mut exit_code),
+            UnitScope::User,
+        )?;
         block_on_jobs(&dbus_conn, &submitted_jobs)?;
 
         let to_start_filtered = filter_units(&units_to_filter, &to_start);
         print_units("starting (post-activation)", &to_start_filtered);
-        for unit in to_start.keys() {
-            match systemd.start_unit(unit, "replace") {
-                Ok(job_path) => {
-                    submitted_jobs.borrow_mut().insert(job_path, Job::Start);
-                }
-                Err(err) => {
-                    eprintln!("Failed to start user unit {unit}: {err}");
-                    exit_code = 4;
-                }
-            }
-        }
+        try_enqueue_many_units(
+            &systemd,
+            &dbus_conn,
+            Job::Start,
+            to_start.keys().map(|x| &**x).collect::<Vec<_>>(),
+            submitted_jobs.clone(),
+            &mut Some(&mut exit_code),
+            UnitScope::User,
+        )?;
         block_on_jobs(&dbus_conn, &submitted_jobs)?;
     }
 
@@ -1756,6 +1784,175 @@ dry-activate: show what would be done if this configuration were activated
     std::process::exit(1);
 }
 
+fn strip_instance_part(name: &str) -> Option<String> {
+    let mut split = name.split('@');
+    if let Some(first) = split.next() {
+        let ext = Path::new(name)
+            .extension()
+            .and_then(|x| x.to_str())
+            .map(|ext| format!(".{ext}"))
+            .unwrap_or(".service".into());
+
+        if !first.ends_with(&ext) {
+            return Some(format!("{first}@{ext}"));
+        }
+    }
+
+    None
+}
+
+fn filter_incompatible_units<'unit>(
+    units: Vec<&'unit str>,
+    systemd: &Proxy<'_, &LocalConnection>,
+    op: &Job,
+    dbus: &LocalConnection,
+    scope: UnitScope,
+) -> Vec<&'unit str> {
+    let props = op.required_unit_props();
+    units
+        .into_iter()
+        .filter(|name| {
+            let unit = systemd.load_unit(name).or_else(|e| {
+                if let Some(try_with) = strip_instance_part(name).filter(|name_without_instance| {
+                    name != name_without_instance && e.name().map(|name| name == "org.freedesktop.systemd1.NoSuchUnit").unwrap_or(false)
+                }) {
+                    systemd.load_unit(&try_with)
+                } else {
+                    Err(e)
+                }
+            });
+
+            let can_x = unit.and_then(|unit| {
+                let unit_proxy =
+                    dbus.with_proxy(
+                        "org.freedesktop.systemd1",
+                        unit,
+                        Duration::from_millis(5000),
+                    );
+                let mut result = true;
+
+                for prop in props.iter() {
+                    result &= unit_proxy.get::<bool>("org.freedesktop.systemd1.Unit", prop)?;
+                }
+
+                Ok(result)
+            })
+            .unwrap_or_else(|e| {
+                eprintln!("warning: Failed determining for {scope} unit {name} whether it can {op}, excluding: {e:?}");
+                false
+            });
+
+            if !can_x {
+                eprintln!(
+                    "warning: {scope} unit {name} cannot {op} ('{}' is false), excluding.",
+                    props.join(" && ")
+                );
+            }
+
+            can_x
+        })
+        .collect::<Vec<_>>()
+}
+
+// On these errors, fall back to executing an operation on each service individually, but
+// fail with a non-zero exit-code.
+const ENQUEUEMANY_DBUS_ERRORS_FALLBACK_FATAL: [&str; 14] = [
+    "org.freedesktop.systemd1.BadUnitSetting",
+    "org.freedesktop.systemd1.JobFailed",
+    "org.freedesktop.systemd1.NoSuchJob",
+    "org.freedesktop.systemd1.OnlyByDependency",
+    "org.freedesktop.systemd1.TransactionJobsConflicting",
+    "org.freedesktop.systemd1.TransactionOrderIsCyclic",
+    "org.freedesktop.systemd1.TransactionIsDestructive",
+    "org.freedesktop.systemd1.UnitMasked",
+    "org.freedesktop.systemd1.UnitGenerated",
+    "org.freedesktop.systemd1.UnitLinked",
+    "org.freedesktop.systemd1.UnitBadPath",
+    "org.freedesktop.systemd1.ConcurrencyLimitReached",
+    "org.freedesktop.systemd1.UnitBusy",
+    "org.freedesktop.DBus.Error.InvalidArgs",
+];
+
+const ENQUEUEMANY_DBUS_ERRORS_FALLBACK_SILENT: [&str; 2] = [
+    // Happens when upgrading from systemd <262. This is not an error,
+    // but a valid case.
+    "org.freedesktop.DBus.Error.UnknownMethod",
+    // Happens when too many units are enqueued.
+    // Very unlikely (happens on MANAGER_MAX_NAMES/2 = 128K/2) though.
+    "org.freedesktop.DBus.Error.LimitsExceeded",
+];
+
+fn try_enqueue_many_units(
+    systemd: &Proxy<'_, &LocalConnection>,
+    dbus: &LocalConnection,
+    op: Job,
+    units: Vec<&str>,
+    submitted_jobs: Rc<RefCell<HashMap<dbus::Path<'static>, Job>>>,
+    exit_code: &mut Option<&mut i32>,
+    scope: UnitScope,
+) -> Result<(), dbus::Error> {
+    let units = filter_incompatible_units(units, systemd, &op, dbus, scope);
+    if units.is_empty() {
+        return Ok(());
+    }
+
+    match systemd.enqueue_unit_job_many(units.clone(), &op.to_string(), "replace", 0) {
+        Ok(jobs) => {
+            for (_, path, _, _, _) in jobs {
+                submitted_jobs
+                    .borrow_mut()
+                    .insert(path.to_owned(), op.clone());
+            }
+        }
+        Err(e)
+            if e.name()
+                .map(|name| {
+                    if ENQUEUEMANY_DBUS_ERRORS_FALLBACK_SILENT.contains(&name) {
+                        log::debug!("EnqueueUnitJobMany() to {op} {scope} units failed with non-fatal error, falling back to performing {op} individually");
+                        true
+                    } else if ENQUEUEMANY_DBUS_ERRORS_FALLBACK_FATAL.contains(&name) {
+                        eprintln!("warning: Failed to {op} {scope} units: {e}\nTrying to {op} individually");
+                        if let Some(exit_code) = exit_code {
+                            **exit_code = 4;
+                        }
+                        true
+                    } else {
+                        false
+                    }
+                })
+                .unwrap_or(false) =>
+        {
+            for unit in units {
+                match op.execute(systemd, unit) {
+                    Ok(path) => {
+                        submitted_jobs
+                            .borrow_mut()
+                            .insert(path.to_owned(), op.clone());
+                    }
+                    Err(err) if op != Job::Stop => {
+                        eprintln!("Failed to {op} {scope} {unit}: {err}");
+                        if let Some(exit_code) = exit_code {
+                            **exit_code = 4;
+                        }
+                    }
+                    _ => {}
+                };
+            }
+        }
+        Err(err) if op != Job::Stop => {
+            eprintln!("Failed to {op} {scope} units: {err}");
+            if let Some(exit_code) = exit_code {
+                **exit_code = 4;
+            }
+        }
+        Err(err) => {
+            log::debug!("Failed attempt to stop units: {err:?}. Continueing anyways.");
+        }
+    };
+
+    Ok(())
+}
+
 /// Performs switch-to-configuration functionality for the entire system
 fn do_system_switch(action: Action) -> anyhow::Result<()> {
     log::debug!("Performing system switch");
@@ -2199,12 +2396,15 @@ won't take effect until you reboot the system.
             eprintln!("stopping the following units: {}", units.join(", "));
         }
 
-        for unit in units_to_stop.keys() {
-            if let Ok(job_path) = systemd.stop_unit(unit, "replace") {
-                let mut j = submitted_jobs.borrow_mut();
-                j.insert(job_path.to_owned(), Job::Stop);
-            };
-        }
+        try_enqueue_many_units(
+            &systemd,
+            &dbus_conn,
+            Job::Stop,
+            units_to_stop.keys().map(|x| &**x).collect::<Vec<_>>(),
+            submitted_jobs.clone(),
+            &mut None,
+            UnitScope::System,
+        )?;
 
         block_on_jobs(&dbus_conn, &submitted_jobs)?;
     }
@@ -2500,19 +2700,15 @@ won't take effect until you reboot the system.
         units.sort_by_key(|name| name.to_lowercase());
         eprintln!("reloading the following units: {}", units.join(", "));
 
-        for unit in units {
-            match systemd.reload_unit(unit, "replace") {
-                Ok(job_path) => {
-                    submitted_jobs
-                        .borrow_mut()
-                        .insert(job_path.clone(), Job::Reload);
-                }
-                Err(err) => {
-                    eprintln!("Failed to reload {unit}: {err}");
-                    exit_code = 4;
-                }
-            }
-        }
+        try_enqueue_many_units(
+            &systemd,
+            &dbus_conn,
+            Job::Reload,
+            units,
+            submitted_jobs.clone(),
+            &mut Some(&mut exit_code),
+            UnitScope::System,
+        )?;
 
         block_on_jobs(&dbus_conn, &submitted_jobs)?;
 
@@ -2529,18 +2725,15 @@ won't take effect until you reboot the system.
         units.sort_by_key(|name| name.to_lowercase());
         eprintln!("restarting the following units: {}", units.join(", "));
 
-        for unit in units {
-            match systemd.restart_unit(unit, "replace") {
-                Ok(job_path) => {
-                    let mut jobs = submitted_jobs.borrow_mut();
-                    jobs.insert(job_path, Job::Restart);
-                }
-                Err(err) => {
-                    eprintln!("Failed to restart {unit}: {err}");
-                    exit_code = 4;
-                }
-            }
-        }
+        try_enqueue_many_units(
+            &systemd,
+            &dbus_conn,
+            Job::Restart,
+            units,
+            submitted_jobs.clone(),
+            &mut Some(&mut exit_code),
+            UnitScope::System,
+        )?;
 
         block_on_jobs(&dbus_conn, &submitted_jobs)?;
 
@@ -2562,18 +2755,15 @@ won't take effect until you reboot the system.
         eprintln!("starting the following units: {}", units.join(", "));
     }
 
-    for unit in units_to_start.keys() {
-        match systemd.start_unit(unit, "replace") {
-            Ok(job_path) => {
-                let mut jobs = submitted_jobs.borrow_mut();
-                jobs.insert(job_path, Job::Start);
-            }
-            Err(err) => {
-                eprintln!("Failed to start {unit}: {err}");
-                exit_code = 4;
-            }
-        }
-    }
+    try_enqueue_many_units(
+        &systemd,
+        &dbus_conn,
+        Job::Start,
+        units_to_start.keys().map(|x| &**x).collect::<Vec<_>>(),
+        submitted_jobs.clone(),
+        &mut Some(&mut exit_code),
+        UnitScope::System,
+    )?;
 
     block_on_jobs(&dbus_conn, &submitted_jobs)?;
 
@@ -2727,6 +2917,8 @@ fn main() -> anyhow::Result<()> {
 mod tests {
     use std::collections::HashMap;
 
+    use crate::strip_instance_part;
+
     #[test]
     fn parse_fstab() {
         {
@@ -3124,4 +3316,21 @@ After=dev-disk-by\x2dlabel-root.device
             MigrationAction::Skip
         );
     }
+
+    #[test]
+    fn stripped_instance() {
+        assert_eq!(None, strip_instance_part("foo.service"));
+        assert_eq!(
+            Some("foo@.service".into()),
+            strip_instance_part("foo@.service")
+        );
+        assert_eq!(
+            Some("foo@.service".into()),
+            strip_instance_part("foo@bar.service")
+        );
+        assert_eq!(
+            Some("foo@.socket".into()),
+            strip_instance_part("foo@bar.socket")
+        );
+    }
 }
