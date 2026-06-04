From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] nixos-init: mount special filesystems in activate
Date: Thu, 04 Jun 2026 11:17:16 +0000
Message-ID: <527922.patch.a9a1b5431d83@nixpkgs.nixlore.dev>
In-Reply-To: <527922@nixpkgs.nixlore.dev>
References: <527922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527922/commits/a9a1b5431d835ffb0fa51aabc343e9d0964518f7
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260604111716.rj6lUwjVdRmeO4DIGP9Mqln4RNobwcQFwSpPgOYVbkE@z>

This makes the entrypoint self-sufficient with respect to /run,
/proc and others, which is needed for nixos-enter which only inherits
a subset of mounts from the host.
---
 .../modules/system/activation/nixos-init.nix  |  9 +++++
 pkgs/by-name/ni/nixos-init/src/activate.rs    | 37 ++++++++++++++++++-
 pkgs/by-name/ni/nixos-init/src/config.rs      | 10 +++++
 pkgs/by-name/ni/nixos-init/src/fs.rs          | 19 +++++++++-
 pkgs/by-name/ni/nixos-init/src/init.rs        | 28 ++++----------
 5 files changed, 81 insertions(+), 22 deletions(-)

diff --git a/nixos/modules/system/activation/nixos-init.nix b/nixos/modules/system/activation/nixos-init.nix
index c7004aa6afda..c5c3c180c397 100644
--- a/nixos/modules/system/activation/nixos-init.nix
+++ b/nixos/modules/system/activation/nixos-init.nix
@@ -2,14 +2,23 @@
   config,
   lib,
   pkgs,
+  utils,
   ...
 }:
 
 let
   cfg = config.system.nixos-init;
 
+  specialFileSystems =
+    (lib.toposort utils.fsBefore (lib.attrValues config.boot.specialFileSystems)).result;
+
   nixosInitConfig = {
     nix_store_mount_opts = config.boot.nixStoreMountOpts;
+    special_filesystems = map (fs: {
+      mountpoint = fs.mountPoint;
+      inherit (fs) device options;
+      fstype = fs.fsType;
+    }) specialFileSystems;
   }
   // lib.optionalAttrs config.boot.kernel.enable {
     firmware = "${config.hardware.firmware}/lib/firmware";
diff --git a/pkgs/by-name/ni/nixos-init/src/activate.rs b/pkgs/by-name/ni/nixos-init/src/activate.rs
index ef96b651c5a5..c48a88474703 100644
--- a/pkgs/by-name/ni/nixos-init/src/activate.rs
+++ b/pkgs/by-name/ni/nixos-init/src/activate.rs
@@ -7,7 +7,11 @@ use std::{
 use anyhow::{Context, Result, bail};
 use pathrs::{Root, flags::RenameFlags};
 
-use crate::{config::Config, fs::atomic_symlink};
+use crate::{
+    config::{Config, SpecialMount},
+    fs::{atomic_symlink, mount},
+    proc_mounts::Mounts,
+};
 
 /// Entrypoint for the `activate` binary.
 ///
@@ -26,9 +30,40 @@ pub fn activate_main() -> Result<()> {
     let config =
         Config::from_toplevel(&toplevel, "/").context("Failed to load nixos-init config")?;
 
+    log::info!("Setting up special filesystems...");
+    setup_special_filesystems(&config.special_filesystems)?;
+
     activate("/", &toplevel, &config)
 }
 
+/// Mount or remount each entry in `boot.specialFileSystems`.
+fn setup_special_filesystems(mounts: &[SpecialMount]) -> Result<()> {
+    let existing = Mounts::parse_from_proc_mounts()?;
+    for m in mounts {
+        let opts = m.options.join(",");
+        if existing.find_mountpoint(&m.mountpoint).is_some() {
+            mount(&[
+                "-t",
+                &m.fstype,
+                "-o",
+                &format!("remount,{opts}"),
+                &m.device,
+                &m.mountpoint,
+            ])
+            .with_context(|| format!("Failed to remount {}", m.mountpoint))?;
+        } else {
+            fs::create_dir_all(&m.mountpoint)
+                .with_context(|| format!("Failed to create {}", m.mountpoint))?;
+            let mut perms = fs::metadata(&m.mountpoint)?.permissions();
+            perms.set_mode(0o755);
+            fs::set_permissions(&m.mountpoint, perms)?;
+            mount(&["-t", &m.fstype, "-o", &opts, &m.device, &m.mountpoint])
+                .with_context(|| format!("Failed to mount {}", m.mountpoint))?;
+        }
+    }
+    Ok(())
+}
+
 /// Activate the system.
 ///
 /// This runs both during boot and during re-activation initiated by switch-to-configuration.
diff --git a/pkgs/by-name/ni/nixos-init/src/config.rs b/pkgs/by-name/ni/nixos-init/src/config.rs
index 802fc6451cb1..697f078b845f 100644
--- a/pkgs/by-name/ni/nixos-init/src/config.rs
+++ b/pkgs/by-name/ni/nixos-init/src/config.rs
@@ -16,6 +16,16 @@ pub struct Config {
     pub sh_binary: Option<String>,
     pub etc_basedir: Option<String>,
     pub etc_metadata_image: Option<String>,
+    #[serde(default)]
+    pub special_filesystems: Vec<SpecialMount>,
+}
+
+#[derive(Deserialize)]
+pub struct SpecialMount {
+    pub mountpoint: String,
+    pub device: String,
+    pub fstype: String,
+    pub options: Vec<String>,
 }
 
 impl Config {
diff --git a/pkgs/by-name/ni/nixos-init/src/fs.rs b/pkgs/by-name/ni/nixos-init/src/fs.rs
index 249cce1e2191..eb62d3ffc498 100644
--- a/pkgs/by-name/ni/nixos-init/src/fs.rs
+++ b/pkgs/by-name/ni/nixos-init/src/fs.rs
@@ -1,7 +1,24 @@
-use std::{fs, path::Path};
+use std::{fs, path::Path, process::Command};
 
 use anyhow::{Context, Result, anyhow};
 
+/// Call `mount` with the provided `args`.
+pub fn mount(args: &[&str]) -> Result<()> {
+    let output = Command::new("mount")
+        .args(args)
+        .output()
+        .context("Failed to run mount. Most likely, the binary is not on PATH")?;
+
+    if !output.status.success() {
+        return Err(anyhow!(
+            "mount executed unsuccessfully: {}",
+            String::from_utf8_lossy(&output.stderr)
+        ));
+    }
+
+    Ok(())
+}
+
 /// Atomically symlink a file.
 ///
 /// This will first symlink the original to a temporary path with a `.tmp` suffix and then move the
diff --git a/pkgs/by-name/ni/nixos-init/src/init.rs b/pkgs/by-name/ni/nixos-init/src/init.rs
index 44af1979f4b2..89e1ca6972b5 100644
--- a/pkgs/by-name/ni/nixos-init/src/init.rs
+++ b/pkgs/by-name/ni/nixos-init/src/init.rs
@@ -1,8 +1,13 @@
-use std::{fs, os::unix::fs::PermissionsExt, path::Path, process::Command};
+use std::{fs, os::unix::fs::PermissionsExt, path::Path};
 
-use anyhow::{Context, Result};
+use anyhow::Result;
 
-use crate::{activate::activate, config::Config, fs::atomic_symlink, proc_mounts::Mounts};
+use crate::{
+    activate::activate,
+    config::Config,
+    fs::{atomic_symlink, mount},
+    proc_mounts::Mounts,
+};
 
 const NIX_STORE_PATH: &str = "/nix/store";
 
@@ -87,20 +92,3 @@ fn remount_nix_store(prefix: &str, nix_store_mount_opts: &[String]) -> Result<()
 
     Ok(())
 }
-
-/// Call `mount` with the provided `args`.
-fn mount(args: &[&str]) -> Result<()> {
-    let output = Command::new("mount")
-        .args(args)
-        .output()
-        .context("Failed to run mount. Most likely, the binary is not on PATH")?;
-
-    if !output.status.success() {
-        return Err(anyhow::anyhow!(
-            "mount executed unsuccessfully: {}",
-            String::from_utf8_lossy(&output.stdout)
-        ));
-    }
-
-    Ok(())
-}
