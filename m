From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] nixos-init: use rustix for mount syscalls instead of shelling out
Date: Thu, 04 Jun 2026 11:17:20 +0000
Message-ID: <527922.patch.6c0621adf7c6@nixpkgs.nixlore.dev>
In-Reply-To: <527922@nixpkgs.nixlore.dev>
References: <527922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527922/commits/6c0621adf7c6840174f6ede6c0f9c51aa7faaa4c
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260604111720.wSEmBlSopEe1SDd1rLi-UJrrgMoyjKxpNTivAIO1qvM@z>

Removes the dependency on a `mount` binary on PATH and avoids
process spawns during activation.
---
 pkgs/by-name/ni/nixos-init/Cargo.toml      |  2 +-
 pkgs/by-name/ni/nixos-init/src/activate.rs | 27 ++++++-------
 pkgs/by-name/ni/nixos-init/src/fs.rs       | 45 ++++++++++++++--------
 pkgs/by-name/ni/nixos-init/src/init.rs     | 19 +++++----
 4 files changed, 56 insertions(+), 37 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-init/Cargo.toml b/pkgs/by-name/ni/nixos-init/Cargo.toml
index 3a947dc9b0b3..70c5413dfa95 100644
--- a/pkgs/by-name/ni/nixos-init/Cargo.toml
+++ b/pkgs/by-name/ni/nixos-init/Cargo.toml
@@ -8,7 +8,7 @@ anyhow = "1.0.98"
 log = "0.4.27"
 env_logger = { version = "0.11.8", default-features = false }
 pathrs = "0.2.2"
-rustix = { version = "1.1.3", features = ["fs"] }
+rustix = { version = "1.1.3", features = ["fs", "mount"] }
 serde = { version = "1.0.228", features = ["derive"] }
 serde_json = "1.0.145"
 bootspec = "2.0.0"
diff --git a/pkgs/by-name/ni/nixos-init/src/activate.rs b/pkgs/by-name/ni/nixos-init/src/activate.rs
index c48a88474703..6067cd5a4c01 100644
--- a/pkgs/by-name/ni/nixos-init/src/activate.rs
+++ b/pkgs/by-name/ni/nixos-init/src/activate.rs
@@ -7,9 +7,11 @@ use std::{
 use anyhow::{Context, Result, bail};
 use pathrs::{Root, flags::RenameFlags};
 
+use rustix::mount::{mount, mount_remount};
+
 use crate::{
     config::{Config, SpecialMount},
-    fs::{atomic_symlink, mount},
+    fs::{atomic_symlink, split_mount_opts},
     proc_mounts::Mounts,
 };
 
@@ -40,25 +42,24 @@ pub fn activate_main() -> Result<()> {
 fn setup_special_filesystems(mounts: &[SpecialMount]) -> Result<()> {
     let existing = Mounts::parse_from_proc_mounts()?;
     for m in mounts {
-        let opts = m.options.join(",");
+        let (flags, data) = split_mount_opts(&m.options);
         if existing.find_mountpoint(&m.mountpoint).is_some() {
-            mount(&[
-                "-t",
-                &m.fstype,
-                "-o",
-                &format!("remount,{opts}"),
-                &m.device,
-                &m.mountpoint,
-            ])
-            .with_context(|| format!("Failed to remount {}", m.mountpoint))?;
+            mount_remount(m.mountpoint.as_str(), flags, data.as_c_str())
+                .with_context(|| format!("Failed to remount {}", m.mountpoint))?;
         } else {
             fs::create_dir_all(&m.mountpoint)
                 .with_context(|| format!("Failed to create {}", m.mountpoint))?;
             let mut perms = fs::metadata(&m.mountpoint)?.permissions();
             perms.set_mode(0o755);
             fs::set_permissions(&m.mountpoint, perms)?;
-            mount(&["-t", &m.fstype, "-o", &opts, &m.device, &m.mountpoint])
-                .with_context(|| format!("Failed to mount {}", m.mountpoint))?;
+            mount(
+                m.device.as_str(),
+                m.mountpoint.as_str(),
+                m.fstype.as_str(),
+                flags,
+                data.as_c_str(),
+            )
+            .with_context(|| format!("Failed to mount {}", m.mountpoint))?;
         }
     }
     Ok(())
diff --git a/pkgs/by-name/ni/nixos-init/src/fs.rs b/pkgs/by-name/ni/nixos-init/src/fs.rs
index eb62d3ffc498..e727208a146a 100644
--- a/pkgs/by-name/ni/nixos-init/src/fs.rs
+++ b/pkgs/by-name/ni/nixos-init/src/fs.rs
@@ -1,22 +1,37 @@
-use std::{fs, path::Path, process::Command};
+use std::{ffi::CString, fs, path::Path};
 
 use anyhow::{Context, Result, anyhow};
+use rustix::mount::MountFlags;
 
-/// Call `mount` with the provided `args`.
-pub fn mount(args: &[&str]) -> Result<()> {
-    let output = Command::new("mount")
-        .args(args)
-        .output()
-        .context("Failed to run mount. Most likely, the binary is not on PATH")?;
-
-    if !output.status.success() {
-        return Err(anyhow!(
-            "mount executed unsuccessfully: {}",
-            String::from_utf8_lossy(&output.stderr)
-        ));
+/// Split mount options into VFS flags and a filesystem data string for `mount(2)`.
+///
+/// # Panics
+///
+/// Panics if any option contains an interior NUL byte.
+pub fn split_mount_opts<S: AsRef<str>>(opts: &[S]) -> (MountFlags, CString) {
+    let mut flags = MountFlags::empty();
+    let mut data = Vec::new();
+    for opt in opts {
+        match opt.as_ref() {
+            "ro" => flags |= MountFlags::RDONLY,
+            "rw" => flags.remove(MountFlags::RDONLY),
+            "nosuid" => flags |= MountFlags::NOSUID,
+            "nodev" => flags |= MountFlags::NODEV,
+            "noexec" => flags |= MountFlags::NOEXEC,
+            "sync" => flags |= MountFlags::SYNCHRONOUS,
+            "dirsync" => flags |= MountFlags::DIRSYNC,
+            "noatime" => flags |= MountFlags::NOATIME,
+            "nodiratime" => flags |= MountFlags::NODIRATIME,
+            "relatime" => flags |= MountFlags::RELATIME,
+            "strictatime" => flags |= MountFlags::STRICTATIME,
+            "lazytime" => flags |= MountFlags::LAZYTIME,
+            other => data.push(other),
+        }
     }
-
-    Ok(())
+    (
+        flags,
+        CString::new(data.join(",")).expect("mount option contains NUL"),
+    )
 }
 
 /// Atomically symlink a file.
diff --git a/pkgs/by-name/ni/nixos-init/src/init.rs b/pkgs/by-name/ni/nixos-init/src/init.rs
index 89e1ca6972b5..63d3ab8edfdb 100644
--- a/pkgs/by-name/ni/nixos-init/src/init.rs
+++ b/pkgs/by-name/ni/nixos-init/src/init.rs
@@ -1,11 +1,12 @@
 use std::{fs, os::unix::fs::PermissionsExt, path::Path};
 
-use anyhow::Result;
+use anyhow::{Context, Result};
+use rustix::mount::{MountFlags, mount_bind, mount_remount};
 
 use crate::{
     activate::activate,
     config::Config,
-    fs::{atomic_symlink, mount},
+    fs::{atomic_symlink, split_mount_opts},
     proc_mounts::Mounts,
 };
 
@@ -82,12 +83,14 @@ fn remount_nix_store(prefix: &str, nix_store_mount_opts: &[String]) -> Result<()
     if !missing_opts.is_empty() {
         log::info!("Remounting /nix/store with {}...", missing_opts.join(","));
 
-        mount(&["--bind", &nix_store_path, &nix_store_path])?;
-        mount(&[
-            "-o",
-            &format!("remount,bind,{}", missing_opts.join(",")),
-            &nix_store_path,
-        ])?;
+        mount_bind(&nix_store_path, &nix_store_path)
+            .with_context(|| format!("Failed to bind-mount {nix_store_path}"))?;
+
+        // MS_REMOUNT|MS_BIND sets the per-mount flags to exactly what is
+        // passed; any flag not included here is cleared.
+        let (flags, data) = split_mount_opts(nix_store_mount_opts);
+        mount_remount(&nix_store_path, MountFlags::BIND | flags, data.as_c_str())
+            .with_context(|| format!("Failed to remount {nix_store_path}"))?;
     }
 
     Ok(())
