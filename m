From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] switch-to-configuration-ng: avoid crashing when fds are closed
Date: Tue, 24 Mar 2026 12:28:30 +0000
Message-ID: <503032.patch.03052ec0e5a1@nixpkgs.nixlore.dev>
In-Reply-To: <503032@nixpkgs.nixlore.dev>
References: <503032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503032/commits/03052ec0e5a1e554a202891ac80c01ec14f5395f
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this was previously implemented as
https://github.com/NixOS/nixpkgs/pull/463029 but that led to
unexpected side effects as documented there and in
https://github.com/NixOS/nixpkgs/pull/498801.

This approach should be safer and still well-maintainable.

Fixes #462179
---
 nixos/tests/all-tests.nix                     |   3 +
 .../nixos-rebuild-target-host-interrupted.nix | 233 ++++++++++++++++++
 .../sw/switch-to-configuration-ng/src/main.rs | 128 +++++-----
 .../src/resilient_logger.rs                   | 127 ++++++++++
 4 files changed, 426 insertions(+), 65 deletions(-)
 create mode 100644 nixos/tests/nixos-rebuild-target-host-interrupted.nix
 create mode 100644 pkgs/by-name/sw/switch-to-configuration-ng/src/resilient_logger.rs

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 9a1cdec2cc76..0e80c0e3c7c6 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1119,6 +1119,9 @@ in
   nixos-rebuild-target-host = runTest {
     imports = [ ./nixos-rebuild-target-host.nix ];
   };
+  nixos-rebuild-target-host-interrupted = runTest {
+    imports = [ ./nixos-rebuild-target-host-interrupted.nix ];
+  };
   nixpkgs = pkgs.callPackage ../modules/misc/nixpkgs/test.nix { inherit evalMinimalConfig; };
   nixpkgs-config-allow-unfree =
     pkgs.callPackage ../modules/misc/nixpkgs/test-nixpkgs-config-allow-unfree.nix
diff --git a/nixos/tests/nixos-rebuild-target-host-interrupted.nix b/nixos/tests/nixos-rebuild-target-host-interrupted.nix
new file mode 100644
index 000000000000..f474b2d53e39
--- /dev/null
+++ b/nixos/tests/nixos-rebuild-target-host-interrupted.nix
@@ -0,0 +1,233 @@
+{ hostPkgs, ... }:
+
+# This test recreates a remote deployment scenario where the connection
+# between deployer and target is closed during the deployment - in this
+# case because the connection goes over a 'reverse ssh' tunnel service
+# that has changes that are being deployed.
+
+# This is not seamless (the deployer doesn't get to see the logs after
+# the disconnect), but is a lot better than the old behaviour, where
+# the switch was aborted and the connection never restored.
+
+{
+  name = "nixos-rebuild-target-host-interrupted";
+
+  # TODO: remove overlay from  nixos/modules/profiles/installation-device.nix
+  #        make it a _small package instead, then remove pkgsReadOnly = false;.
+  node.pkgsReadOnly = false;
+
+  nodes = {
+    deployer =
+      {
+        nodes,
+        lib,
+        pkgs,
+        ...
+      }:
+      let
+        inherit (import ./ssh-keys.nix pkgs) snakeOilPrivateKey snakeOilPublicKey;
+      in
+      {
+        imports = [
+          ../modules/profiles/installation-device.nix
+        ];
+
+        nix.settings = {
+          substituters = lib.mkForce [ ];
+          hashed-mirrors = null;
+          connect-timeout = 1;
+        };
+
+        system.includeBuildDependencies = true;
+
+        virtualisation = {
+          cores = 2;
+          memorySize = 3072;
+        };
+
+        services.openssh.enable = true;
+        users.users.root.openssh.authorizedKeys.keys = [ nodes.target.system.build.publicKey ];
+
+        system.extraDependencies = [
+          # so that it's included in the build and doesn't need to be
+          # built again inside the test:
+          pkgs.switch-to-configuration-ng
+          pkgs.nixos-rebuild-ng
+        ];
+
+        system.build.privateKey = snakeOilPrivateKey;
+        system.build.publicKey = snakeOilPublicKey;
+        system.switch.enable = true;
+
+        services.getty.autologinUser = lib.mkForce "root";
+      };
+
+    target =
+      {
+        nodes,
+        lib,
+        pkgs,
+        ...
+      }:
+      let
+        inherit (import ./ssh-keys.nix pkgs) snakeOilPrivateKey snakeOilPublicKey;
+        targetConfig = {
+          documentation.enable = false;
+          services.openssh.enable = true;
+          system.build.privateKey = snakeOilPrivateKey;
+          system.build.publicKey = snakeOilPublicKey;
+
+          users.users.root.openssh.authorizedKeys.keys = [ nodes.deployer.system.build.publicKey ];
+          users.users.alice.openssh.authorizedKeys.keys = [ nodes.deployer.system.build.publicKey ];
+          users.users.bob.openssh.authorizedKeys.keys = [ nodes.deployer.system.build.publicKey ];
+
+          users.users.alice.extraGroups = [ "wheel" ];
+          users.users.bob.extraGroups = [ "wheel" ];
+
+          # Disable sudo for root to ensure sudo isn't called without `--sudo`
+          security.sudo.extraRules = lib.mkForce [
+            {
+              groups = [ "wheel" ];
+              commands = [ { command = "ALL"; } ];
+            }
+            {
+              users = [ "alice" ];
+              commands = [
+                {
+                  command = "ALL";
+                  options = [ "NOPASSWD" ];
+                }
+              ];
+            }
+          ];
+
+          nix.settings.trusted-users = [ "@wheel" ];
+
+          services.autossh-ng.sessions.will-be-interrupted-by-rebuild = {
+            user = "root";
+            destination = "deployer";
+            extraArguments = "-R2222:localhost:22";
+            hostKeyChecking = false;
+          };
+          # Faster retry to avoid slow test
+          systemd.services.autossh-ng-will-be-interrupted-by-rebuild.serviceConfig.RestartSec =
+            lib.mkForce "1s";
+        };
+      in
+      {
+        imports = [ ./common/user-account.nix ];
+
+        config = lib.mkMerge [
+          targetConfig
+          {
+            system.build = {
+              inherit targetConfig;
+            };
+            system.switch.enable = true;
+
+            networking.hostName = "target";
+          }
+        ];
+      };
+  };
+
+  testScript =
+    { nodes, ... }:
+    let
+      sshConfig = builtins.toFile "ssh.conf" ''
+        UserKnownHostsFile=/dev/null
+        StrictHostKeyChecking=no
+      '';
+
+      targetConfigJSON = hostPkgs.writeText "target-configuration.json" (
+        builtins.toJSON nodes.target.system.build.targetConfig
+      );
+
+      targetNetworkJSON = hostPkgs.writeText "target-network.json" (
+        builtins.toJSON nodes.target.system.build.networkConfig
+      );
+
+      configFile =
+        hostname:
+        hostPkgs.writeText "configuration.nix" # nix
+          ''
+            { lib, pkgs, modulesPath, ... }: {
+              imports = [
+                (modulesPath + "/virtualisation/qemu-vm.nix")
+                (modulesPath + "/testing/test-instrumentation.nix")
+                (modulesPath + "/../tests/common/user-account.nix")
+                (lib.modules.importJSON ./target-configuration.json)
+                (lib.modules.importJSON ./target-network.json)
+                ./hardware-configuration.nix
+              ];
+
+              boot.loader.grub = {
+                enable = true;
+                device = "/dev/vda";
+                forceInstall = true;
+              };
+
+              # We're changing the '-E' parameter to the new hostname here,
+              # not because we care about the logs, but because we want to
+              # force the scenario where the connection is broken during the
+              # deployment (because the autossh-ng service is stopped and
+              # started):
+              services.autossh-ng.sessions.will-be-interrupted-by-rebuild.extraArguments = "-R2222:localhost:22 -E ${hostname}";
+
+              # this will be asserted to validate the switch happened:
+              networking.hostName = "${hostname}";
+            }
+          '';
+    in
+    # python
+    ''
+      start_all()
+      target.wait_for_open_port(22)
+
+      deployer.wait_until_succeeds("ping -c1 target")
+      deployer.succeed("install -Dm 600 ${nodes.deployer.system.build.privateKey} ~root/.ssh/id_ecdsa")
+      deployer.succeed("install ${sshConfig} ~root/.ssh/config")
+
+      target.succeed("nixos-generate-config")
+      target.succeed("install -Dm 600 ${nodes.target.system.build.privateKey} ~root/.ssh/id_ecdsa")
+      deployer.succeed("scp alice@target:/etc/nixos/hardware-configuration.nix /root/hardware-configuration.nix")
+      target.wait_for_unit("autossh-ng-will-be-interrupted-by-rebuild.service")
+
+      deployer.copy_from_host("${configFile "config-1-deployed"}", "/root/configuration-1.nix")
+      deployer.copy_from_host("${configFile "config-2-deployed"}", "/root/configuration-2.nix")
+      deployer.copy_from_host("${targetNetworkJSON}", "/root/target-network.json")
+      deployer.copy_from_host("${targetConfigJSON}", "/root/target-configuration.json")
+
+      with subtest("Deploy to alice@target via reverse ssh"):
+        deployer.wait_for_unit("multi-user.target")
+        # Uses TTY/send_chars instead of deployer.succeed to set NIX_SSHOPTS
+        deployer.send_chars("NIX_SSHOPTS=\"-p 2222 -v\" nixos-rebuild switch -I nixos-config=/root/configuration-1.nix --target-host alice@localhost --sudo\n")
+
+        # the connection breaks, but the 'switch' should now continue in the background:
+        deployer.wait_until_tty_matches("1", "error: while running command with remote sudo")
+
+        def deployed(last_try: bool) -> bool:
+            target_hostname = deployer.succeed("ssh alice@target cat /etc/hostname", timeout=20).rstrip()
+            if last_try:
+                print(f"Still seeing hostname {target_hostname}")
+            return target_hostname == "config-1-deployed"
+        retry(deployed)
+
+      with subtest("Deploy to bob@target via reverse ssh with password-based sudo"):
+        deployer.wait_for_unit("multi-user.target")
+        # Uses TTY/send_chars instead of deployer.succeed to set NIX_SSHOPTS and for ask-sudo-password
+        deployer.send_chars("NIX_SSHOPTS=\"-p 2222\" nixos-rebuild switch -I nixos-config=/root/configuration-2.nix --target-host bob@localhost --ask-sudo-password\n")
+        deployer.wait_until_tty_matches("1", "password for bob")
+        deployer.send_chars("${nodes.target.users.users.bob.password}\n")
+
+        # the connection breaks, but the 'switch' should now continue in the background:
+        deployer.wait_until_tty_matches("1", "error: while running command with remote sudo")
+
+        def deployed(last_try: bool) -> bool:
+            target_hostname = deployer.succeed("ssh alice@target cat /etc/hostname", timeout=20).rstrip()
+            if last_try:
+                print(f"Still seeing hostname {target_hostname}")
+            return target_hostname == "config-2-deployed"
+        retry(deployed)
+    '';
+}
diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
index ff7b8874a4c2..52e6080277e8 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
@@ -6,7 +6,7 @@ use std::{
     cell::RefCell,
     collections::HashMap,
     io::{BufRead, Read, Write},
-    os::unix::{fs::PermissionsExt, process::CommandExt},
+    os::unix::fs::PermissionsExt,
     path::{Path, PathBuf},
     rc::Rc,
     str::FromStr,
@@ -30,7 +30,6 @@ use nix::{
     },
 };
 use regex::Regex;
-use syslog::Facility;
 
 mod systemd_manager {
     #![allow(non_upper_case_globals)]
@@ -50,6 +49,8 @@ mod logind_manager {
     include!(concat!(env!("OUT_DIR"), "/logind_manager.rs"));
 }
 
+mod resilient_logger;
+
 use crate::systemd_manager::OrgFreedesktopSystemd1Manager;
 use crate::{
     logind_manager::OrgFreedesktopLogin1Manager,
@@ -161,16 +162,15 @@ fn do_pre_switch_check(command: &str, toplevel: &Path, action: &Action) -> Resul
         bail!("missing first argument in pre-switch check");
     };
 
-    match std::process::Command::new(argv0)
+    match resilient_logger::LoggedCommand::new(argv0)
         .args(cmd_split.collect::<Vec<&str>>())
         .arg(toplevel)
         .arg::<&str>(action.into())
-        .spawn()
-        .map(|mut child| child.wait())
+        .spawn_and_wait()
     {
-        Ok(Ok(status)) if status.success() => {}
+        Ok(status) if status.success() => {}
         _ => {
-            eprintln!("Pre-switch checks failed");
+            log::error!("Pre-switch checks failed");
             std::process::exit(1);
         }
     }
@@ -184,15 +184,14 @@ fn do_install_bootloader(command: &str, toplevel: &Path) -> Result<()> {
         bail!("missing first argument in install bootloader commands");
     };
 
-    match std::process::Command::new(argv0)
+    match resilient_logger::LoggedCommand::new(argv0)
         .args(cmd_split.collect::<Vec<&str>>())
         .arg(toplevel)
-        .spawn()
-        .map(|mut child| child.wait())
+        .spawn_and_wait()
     {
-        Ok(Ok(status)) if status.success() => {}
+        Ok(status) if status.success() => {}
         _ => {
-            eprintln!("Failed to install bootloader");
+            log::error!("Failed to install bootloader");
             std::process::exit(1);
         }
     }
@@ -933,7 +932,7 @@ fn do_user_switch(parent_exe: String) -> anyhow::Result<()> {
             .context("Failed to get full path to current executable")?
             .as_path()
     {
-        eprintln!(
+        log::error!(
             r#"This program is not meant to be called from outside of switch-to-configuration."#
         );
         die();
@@ -1010,6 +1009,14 @@ fn do_system_switch(action: Action) -> anyhow::Result<()> {
         LevelFilter::Info
     };
 
+    if resilient_logger::init(log_level).is_err() {
+        bail!("Failed to initialize logger");
+    }
+    // Careful: always use 'log::' to create logging
+    // after this point, as stdout/stderr may get closed
+    // and writing to those after that would cause a
+    // panic.
+
     let action = ACTION.get_or_init(|| action);
     log::debug!("Using action {:?}", action);
 
@@ -1034,7 +1041,7 @@ fn do_system_switch(action: Action) -> anyhow::Result<()> {
             .map(|id| distro_id_re.is_match(id))
             .unwrap_or_default()
     {
-        eprintln!("This is not a NixOS installation!");
+        log::error!("This is not a NixOS installation!");
         die();
     }
 
@@ -1049,20 +1056,16 @@ fn do_system_switch(action: Action) -> anyhow::Result<()> {
         .create(true)
         .open("/run/nixos/switch-to-configuration.lock")
     else {
-        eprintln!("Could not open lock");
+        log::error!("Could not open lock");
         die();
     };
 
     log::debug!("Acquiring lock on file /run/nixos/switch-to-configuration.lock");
     let Ok(_lock) = Flock::lock(lock, FlockArg::LockExclusiveNonblock) else {
-        eprintln!("Could not acquire lock");
+        log::error!("Could not acquire lock");
         die();
     };
 
-    if syslog::init(Facility::LOG_USER, log_level, Some("nixos")).is_err() {
-        bail!("Failed to initialize logger");
-    }
-
     if std::env::var("NIXOS_NO_CHECK")
         .as_deref()
         .unwrap_or_default()
@@ -1106,7 +1109,7 @@ fn do_system_switch(action: Action) -> anyhow::Result<()> {
 
     // Check if we can activate the new configuration.
     if current_init_interface_version != new_init_interface_version {
-        eprintln!(
+        log::error!(
             r#"Warning: the new NixOS configuration has an ‘init’ that is
 incompatible with the current configuration.  The new configuration
 won't take effect until you reboot the system.
@@ -1365,14 +1368,14 @@ won't take effect until you reboot the system.
             // Swap entry disappeared, so turn it off.  Can't use "systemctl stop" here because
             // systemd has lots of alias units that prevent a stop from actually calling "swapoff".
             if *action == Action::DryActivate {
-                eprintln!("would stop swap device: {}", &device);
+                log::warn!("would stop swap device: {}", &device);
             } else {
-                eprintln!("stopping swap device: {}", &device);
+                log::warn!("stopping swap device: {}", &device);
                 let c_device = std::ffi::CString::new(device.clone())
                     .context("failed to convert device to cstring")?;
                 if unsafe { nix::libc::swapoff(c_device.as_ptr()) } != 0 {
                     let err = std::io::Error::last_os_error();
-                    eprintln!("Failed to stop swapping to {device}: {err}");
+                    log::error!("Failed to stop swapping to {device}: {err}");
                 }
             }
         }
@@ -1407,7 +1410,7 @@ won't take effect until you reboot the system.
                 .map(String::as_str)
                 .collect::<Vec<&str>>();
             units.sort_by_key(|name| name.to_lowercase());
-            eprintln!("would stop the following units: {}", units.join(", "));
+            log::warn!("would stop the following units: {}", units.join(", "));
         }
 
         if !units_to_skip.is_empty() {
@@ -1416,24 +1419,23 @@ won't take effect until you reboot the system.
                 .map(String::as_str)
                 .collect::<Vec<&str>>();
             units.sort_by_key(|name| name.to_lowercase());
-            eprintln!(
+            log::warn!(
                 "would NOT stop the following changed units: {}",
                 units.join(", ")
             );
         }
 
-        eprintln!("would activate the configuration...");
-        _ = std::process::Command::new(out.join("dry-activate"))
+        log::warn!("would activate the configuration...");
+        _ = resilient_logger::LoggedCommand::new(out.join("dry-activate"))
             .arg(&out)
-            .spawn()
-            .map(|mut child| child.wait());
+            .spawn_and_wait();
 
         // Handle the activation script requesting the restart or reload of a unit.
 
         if std::fs::exists(DRY_RESTART_BY_ACTIVATION_LIST_FILE)?
             || std::fs::exists(DRY_RELOAD_BY_ACTIVATION_LIST_FILE)?
         {
-            eprintln!("WARN: restarting or reloading systemd units from the activation script is deprecated and will be removed in NixOS 26.11.");
+            log::warn!("WARN: restarting or reloading systemd units from the activation script is deprecated and will be removed in NixOS 26.11.");
         }
 
         for unit in std::fs::read_to_string(DRY_RESTART_BY_ACTIVATION_LIST_FILE)
@@ -1510,7 +1512,7 @@ won't take effect until you reboot the system.
             .with_context(|| format!("Failed to remove {DRY_RELOAD_BY_ACTIVATION_LIST_FILE}"))?;
 
         if restart_systemd {
-            eprintln!("would restart systemd");
+            log::warn!("would restart systemd");
         }
 
         if !units_to_reload.is_empty() {
@@ -1519,7 +1521,7 @@ won't take effect until you reboot the system.
                 .map(String::as_str)
                 .collect::<Vec<&str>>();
             units.sort_by_key(|name| name.to_lowercase());
-            eprintln!("would reload the following units: {}", units.join(", "));
+            log::warn!("would reload the following units: {}", units.join(", "));
         }
 
         if !units_to_restart.is_empty() {
@@ -1528,7 +1530,7 @@ won't take effect until you reboot the system.
                 .map(String::as_str)
                 .collect::<Vec<&str>>();
             units.sort_by_key(|name| name.to_lowercase());
-            eprintln!("would restart the following units: {}", units.join(", "));
+            log::warn!("would restart the following units: {}", units.join(", "));
         }
 
         let units_to_start_filtered = filter_units(&units_to_filter, &units_to_start);
@@ -1538,7 +1540,7 @@ won't take effect until you reboot the system.
                 .map(String::as_str)
                 .collect::<Vec<&str>>();
             units.sort_by_key(|name| name.to_lowercase());
-            eprintln!("would start the following units: {}", units.join(", "));
+            log::warn!("would start the following units: {}", units.join(", "));
         }
 
         std::process::exit(0);
@@ -1553,7 +1555,7 @@ won't take effect until you reboot the system.
                 .map(String::as_str)
                 .collect::<Vec<&str>>();
             units.sort_by_key(|name| name.to_lowercase());
-            eprintln!("stopping the following units: {}", units.join(", "));
+            log::warn!("stopping the following units: {}", units.join(", "));
         }
 
         for unit in units_to_stop.keys() {
@@ -1572,7 +1574,7 @@ won't take effect until you reboot the system.
             .map(String::as_str)
             .collect::<Vec<&str>>();
         units.sort_by_key(|name| name.to_lowercase());
-        eprintln!(
+        log::warn!(
             "NOT restarting the following changed units: {}",
             units.join(", "),
         );
@@ -1584,18 +1586,17 @@ won't take effect until you reboot the system.
     let mut exit_code = 0;
 
     // Activate the new configuration (i.e., update /etc, make accounts, and so on).
-    eprintln!("activating the configuration...");
-    match std::process::Command::new(out.join("activate"))
+    log::warn!("activating the configuration...");
+    match resilient_logger::LoggedCommand::new(out.join("activate"))
         .arg(&out)
-        .spawn()
-        .map(|mut child| child.wait())
+        .spawn_and_wait()
     {
-        Ok(Ok(status)) if status.success() => {}
+        Ok(status) if status.success() => {}
         Err(_) => {
             // allow toplevel to not have an activation script
         }
         _ => {
-            eprintln!("Failed to run activate script");
+            log::warn!("Failed to run activate script");
             exit_code = 2;
         }
     }
@@ -1603,7 +1604,7 @@ won't take effect until you reboot the system.
     if std::fs::exists(RESTART_BY_ACTIVATION_LIST_FILE)?
         || std::fs::exists(RELOAD_BY_ACTIVATION_LIST_FILE)?
     {
-        eprintln!("WARN: restarting or reloading systemd units from the activation script is deprecated and will be removed in NixOS 26.11.");
+        log::warn!("WARN: restarting or reloading systemd units from the activation script is deprecated and will be removed in NixOS 26.11.");
     }
 
     // Handle the activation script requesting the restart or reload of a unit.
@@ -1685,7 +1686,7 @@ won't take effect until you reboot the system.
     // Restart systemd if necessary. Note that this is done using the current version of systemd,
     // just in case the new one has trouble communicating with the running pid 1.
     if restart_systemd {
-        eprintln!("restarting systemd...");
+        log::warn!("restarting systemd...");
         *systemd_is_reloading.borrow_mut() = true;
         _ = systemd.reexecute(); // we don't get a dbus reply here
 
@@ -1737,7 +1738,7 @@ won't take effect until you reboot the system.
     // Reload user units
     match logind.list_users() {
         Err(err) => {
-            eprintln!("Unable to list users with logind: {err}");
+            log::error!("Unable to list users with logind: {err}");
             die();
         }
         Ok(users) => {
@@ -1755,21 +1756,19 @@ won't take effect until you reboot the system.
                     .get("org.freedesktop.login1.User", "RuntimePath")
                     .with_context(|| format!("Failed to get runtime directory for {name}"))?;
 
-                eprintln!("reloading user units for {name}...");
+                log::warn!("reloading user units for {name}...");
                 let myself = Path::new("/proc/self/exe")
                     .canonicalize()
                     .context("Failed to get full path to /proc/self/exe")?;
 
                 log::debug!("Performing user switch for {name}");
-                std::process::Command::new(&myself)
+                resilient_logger::LoggedCommand::new(&myself)
                     .uid(uid)
                     .gid(gid)
                     .env_clear()
                     .env("XDG_RUNTIME_DIR", runtime_path)
                     .env("__NIXOS_SWITCH_TO_CONFIGURATION_PARENT_EXE", &myself)
-                    .spawn()
-                    .with_context(|| format!("Failed to spawn user activation for {name}"))?
-                    .wait()
+                    .spawn_and_wait()
                     .with_context(|| format!("Failed to run user activation for {name}"))?;
             }
         }
@@ -1781,14 +1780,14 @@ won't take effect until you reboot the system.
     // default dependency on sysinit.target. sysinit-reactivation.target ensures that services
     // ordered BEFORE sysinit.target get re-started in the correct order. Ordering between these
     // services is respected.
-    eprintln!("restarting {SYSINIT_REACTIVATION_TARGET}");
+    log::warn!("restarting {SYSINIT_REACTIVATION_TARGET}");
     match systemd.restart_unit(SYSINIT_REACTIVATION_TARGET, "replace") {
         Ok(job_path) => {
             let mut jobs = submitted_jobs.borrow_mut();
             jobs.insert(job_path, Job::Restart);
         }
         Err(err) => {
-            eprintln!("Failed to restart {SYSINIT_REACTIVATION_TARGET}: {err}");
+            log::error!("Failed to restart {SYSINIT_REACTIVATION_TARGET}: {err}");
             exit_code = 4;
         }
     }
@@ -1833,7 +1832,7 @@ won't take effect until you reboot the system.
             .map(String::as_str)
             .collect::<Vec<&str>>();
         units.sort_by_key(|name| name.to_lowercase());
-        eprintln!("reloading the following units: {}", units.join(", "));
+        log::warn!("reloading the following units: {}", units.join(", "));
 
         for unit in units {
             match systemd.reload_unit(unit, "replace") {
@@ -1843,7 +1842,7 @@ won't take effect until you reboot the system.
                         .insert(job_path.clone(), Job::Reload);
                 }
                 Err(err) => {
-                    eprintln!("Failed to reload {unit}: {err}");
+                    log::error!("Failed to reload {unit}: {err}");
                     exit_code = 4;
                 }
             }
@@ -1862,7 +1861,7 @@ won't take effect until you reboot the system.
             .map(String::as_str)
             .collect::<Vec<&str>>();
         units.sort_by_key(|name| name.to_lowercase());
-        eprintln!("restarting the following units: {}", units.join(", "));
+        log::warn!("restarting the following units: {}", units.join(", "));
 
         for unit in units {
             match systemd.restart_unit(unit, "replace") {
@@ -1871,7 +1870,7 @@ won't take effect until you reboot the system.
                     jobs.insert(job_path, Job::Restart);
                 }
                 Err(err) => {
-                    eprintln!("Failed to restart {unit}: {err}");
+                    log::error!("Failed to restart {unit}: {err}");
                     exit_code = 4;
                 }
             }
@@ -1894,7 +1893,7 @@ won't take effect until you reboot the system.
             .map(String::as_str)
             .collect::<Vec<&str>>();
         units.sort_by_key(|name| name.to_lowercase());
-        eprintln!("starting the following units: {}", units.join(", "));
+        log::warn!("starting the following units: {}", units.join(", "));
     }
 
     for unit in units_to_start.keys() {
@@ -1904,7 +1903,7 @@ won't take effect until you reboot the system.
                 jobs.insert(job_path, Job::Start);
             }
             Err(err) => {
-                eprintln!("Failed to start {unit}: {err}");
+                log::error!("Failed to start {unit}: {err}");
                 exit_code = 4;
             }
         }
@@ -1918,7 +1917,7 @@ won't take effect until you reboot the system.
     for (unit, job, result) in finished_jobs.borrow().values() {
         match result.as_str() {
             "timeout" | "failed" | "dependency" => {
-                eprintln!("Failed to {job} {unit}");
+                log::error!("Failed to {job} {unit}");
                 exit_code = 4;
             }
             _ => {}
@@ -1995,7 +1994,7 @@ won't take effect until you reboot the system.
 
     if !new_units.is_empty() {
         new_units.sort_by_key(|name| name.to_lowercase());
-        eprintln!(
+        log::warn!(
             "the following new units were started: {}",
             new_units.join(", ")
         );
@@ -2003,17 +2002,16 @@ won't take effect until you reboot the system.
 
     if !failed_units.is_empty() {
         failed_units.sort_by_key(|name| name.to_lowercase());
-        eprintln!(
+        log::warn!(
             "warning: the following units failed: {}",
             failed_units.join(", ")
         );
-        _ = std::process::Command::new(new_systemd.join("bin/systemctl"))
+        _ = resilient_logger::LoggedCommand::new(new_systemd.join("bin/systemctl"))
             .arg("status")
             .arg("--no-pager")
             .arg("--full")
             .args(failed_units)
-            .spawn()
-            .map(|mut child| child.wait());
+            .spawn_and_wait();
 
         exit_code = 4;
     }
diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/resilient_logger.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/resilient_logger.rs
new file mode 100644
index 000000000000..264d8b0bf201
--- /dev/null
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/src/resilient_logger.rs
@@ -0,0 +1,127 @@
+use log::{Log, Metadata, Record, Level, LevelFilter, SetLoggerError};
+
+use std::backtrace::Backtrace;
+use std::ffi::OsStr;
+use std::io::{self, BufRead, BufReader, Read, Write};
+use std::os::unix::process::CommandExt;
+use std::panic;
+use std::process::{Command, ExitStatus, Stdio};
+use std::thread::{self, JoinHandle};
+
+use syslog::{BasicLogger, Facility, Formatter3164};
+
+struct ResilientLogger {
+    syslog: BasicLogger,
+}
+
+impl Log for ResilientLogger {
+    fn enabled(&self, _: &Metadata) -> bool {
+        true
+    }
+    fn log(&self, record: &Record) {
+        self.syslog.log(record);
+        if record.level() <= Level::Warn {
+            let _ = writeln!(io::stderr(), "{}", record.args());
+        } else {
+            let _ = writeln!(io::stdout(), "{}", record.args());
+        }
+    }
+    fn flush(&self) {
+        // Intentionally ignore errors here
+        let _ = io::stdout().flush();
+        let _ = io::stderr().flush();
+    }
+}
+
+pub fn init(log_level: LevelFilter) -> Result<(), SetLoggerError> {
+    log::set_max_level(log_level);
+    let formatter = Formatter3164 {
+        facility: Facility::LOG_USER,
+        hostname: None,
+        process: "nixos".into(),
+        pid: 0,
+    };
+    let syslog_logger = syslog::unix(formatter).expect("nope");
+    let resilient_logger = ResilientLogger {
+      syslog: BasicLogger::new(syslog_logger)
+    };
+    log::set_boxed_logger(Box::new(resilient_logger))?;
+
+    panic::set_hook(Box::new(|panic_info| {
+        let backtrace = Backtrace::force_capture();
+        log::error!("panic occurred: {panic_info}\n{backtrace}");
+    }));
+
+    Ok(())
+}
+
+pub struct LoggedCommand(Command);
+
+impl LoggedCommand {
+    pub fn new<S: AsRef<OsStr>>(program: S) -> Self {
+        let mut cmd = Command::new(program);
+        cmd.stdout(Stdio::piped())
+           .stderr(Stdio::piped());
+        Self(cmd)
+    }
+
+    pub fn arg<S: AsRef<OsStr>>(mut self, arg: S) -> Self {
+        self.0.arg(arg);
+        self
+    }
+
+    pub fn args<I, S>(mut self, args: I) -> Self
+    where
+        I: IntoIterator<Item = S>,
+        S: AsRef<OsStr>,
+    {
+        self.0.args(args);
+        self
+    }
+
+    pub fn uid(mut self, id: u32) -> Self {
+        self.0.uid(id);
+        self
+    }
+
+    pub fn gid(mut self, id: u32) -> Self {
+        self.0.gid(id);
+        self
+    }
+
+    pub fn env_clear(mut self) -> Self {
+        self.0.env_clear();
+        self
+    }
+
+    pub fn env<K, V>(mut self, key: K, val: V) -> Self
+    where
+        K: AsRef<OsStr>,
+        V: AsRef<OsStr>,
+    {
+        self.0.env(key, val);
+        self
+    }
+
+    fn pipe_to(fd: impl Read + Send + 'static, level: Level) -> JoinHandle<()> {
+        let reader = BufReader::new(fd);
+        thread::spawn(move || {
+            // Intentionally ignore errors here
+            for line in reader.lines().map_while(Result::ok) {
+                log::log!(level, "{}", line)
+            }
+        })
+    }
+
+    pub fn spawn_and_wait(mut self) -> std::io::Result<ExitStatus> {
+        let mut child = self.0.spawn()?;
+        let out = Self::pipe_to(child.stdout.take().unwrap(), Level::Info);
+        let err = Self::pipe_to(child.stderr.take().unwrap(), Level::Warn);
+
+        // Intentionally ignore errors here
+        let _ = out.join();
+        let _ = err.join();
+
+        child.wait()
+    }
+}
