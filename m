From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] nixos: make /bin a symlink to usr/bin
Date: Fri, 04 Dec 2026 11:44:15 +0000
Message-ID: <597473.patch.16b55d8d7024@nixpkgs.nixlore.dev>
In-Reply-To: <597473@nixpkgs.nixlore.dev>
References: <597473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597473/commits/16b55d8d7024d130d30552d5774cc8b1089dd05b
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd taints the system when /bin and /usr/bin are separate
directories. Currently we patch that check out, but we'd like
to drop that patch.
---
 nixos/modules/config/shells-environment.nix |  19 +++-
 nixos/tests/systemd-no-tainted.nix          |   5 +
 pkgs/by-name/ni/nixos-init/src/activate.rs  | 112 +++++++++++++++++++-
 3 files changed, 128 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
index 0623ae6fdaeb..7304eaf880b0 100644
--- a/nixos/modules/config/shells-environment.nix
+++ b/nixos/modules/config/shells-environment.nix
@@ -270,10 +270,21 @@ in
     system.activationScripts.binsh = lib.stringAfter [ "stdio" ] ''
       # Create the required /bin/sh symlink; otherwise lots of things
       # (notably the system() function) won't work.
-      mkdir -p /bin
-      chmod 0755 /bin
-      ln -sfn "${cfg.binsh}" /bin/.sh.tmp
-      mv /bin/.sh.tmp /bin/sh # atomically replace /bin/sh
+      # The symlink lives in /usr/bin and /bin is a symlink to usr/bin,
+      # otherwise systemd taints the system with unmerged-usr.
+      mkdir -p /usr/bin
+      chmod 0755 /usr/bin
+      ln -sfn "${cfg.binsh}" /usr/bin/.sh.tmp
+      mv /usr/bin/.sh.tmp /usr/bin/sh # atomically replace /usr/bin/sh
+
+      ln -sfn usr/bin /.bin.tmp
+      if [ -d /bin ] && [ ! -L /bin ]; then
+        mv --exchange --no-target-directory /.bin.tmp /bin
+        rm -f /.bin.tmp/sh
+        rmdir /.bin.tmp
+      else
+        mv --no-target-directory /.bin.tmp /bin # atomically replace /bin
+      fi
     '';
 
   };
diff --git a/nixos/tests/systemd-no-tainted.nix b/nixos/tests/systemd-no-tainted.nix
index 8b3059345181..639984afa19f 100644
--- a/nixos/tests/systemd-no-tainted.nix
+++ b/nixos/tests/systemd-no-tainted.nix
@@ -11,5 +11,10 @@
         print(output)
         assert "Tainted" not in output
         assert "unmerged-usr" not in output
+
+    with subtest("activation migrates a /bin directory to a symlink"):
+        machine.succeed("rm /bin && mkdir /bin && ln -s /usr/bin/sh /bin/sh")
+        machine.succeed("/run/current-system/activate")
+        machine.succeed("test \"$(readlink /bin)\" = usr/bin")
   '';
 }
diff --git a/pkgs/by-name/ni/nixos-init/src/activate.rs b/pkgs/by-name/ni/nixos-init/src/activate.rs
index 6b5ac049a528..3e9e783c261e 100644
--- a/pkgs/by-name/ni/nixos-init/src/activate.rs
+++ b/pkgs/by-name/ni/nixos-init/src/activate.rs
@@ -1,9 +1,11 @@
 use std::{
     fs,
+    os::unix::fs::PermissionsExt,
     path::{Path, PathBuf},
 };
 
 use anyhow::{Context, Result};
+use pathrs::{Root, flags::RenameFlags};
 
 use crate::{config::Config, fs::atomic_symlink};
 
@@ -21,6 +23,9 @@ pub fn activate(prefix: &str, toplevel: impl AsRef<Path>, config: &Config) -> Re
     log::info!("Setting up firmware search paths...");
     setup_firmware_search_path(&config.firmware)?;
 
+    log::info!("Setting up /usr/bin...");
+    setup_usrbin(prefix)?;
+
     if let Some(env_path) = &config.env_binary {
         log::info!("Setting up /usr/bin/env...");
         setup_usrbinenv(prefix, env_path)?;
@@ -35,7 +40,22 @@ pub fn activate(prefix: &str, toplevel: impl AsRef<Path>, config: &Config) -> Re
         log::info!("No sh binary provided. Not setting up /bin/sh.");
     }
 
-    Ok(())
+    log::info!("Setting up /bin...");
+    setup_bin_symlink(prefix)
+}
+
+/// Create `/usr/bin` if it doesn't exist.
+///
+/// The mode is only set on a newly created directory, so an existing directory or mount (e.g.
+/// envfs) is left alone.
+fn setup_usrbin(prefix: &str) -> Result<()> {
+    let usrbin_path = PathBuf::from(prefix).join("usr/bin");
+    if usrbin_path.exists() {
+        return Ok(());
+    }
+    fs::create_dir_all(&usrbin_path).context("Failed to create /usr/bin")?;
+    fs::set_permissions(&usrbin_path, fs::Permissions::from_mode(0o755))
+        .context("Failed to set permissions on /usr/bin")
 }
 
 /// Setup modprobe so that the kernel can find the wrapped binary.
@@ -97,7 +117,6 @@ fn setup_firmware_search_path(firmware: impl AsRef<Path>) -> Result<()> {
 /// We do this here accidentally. `/usr/bin/env` is currently load-bearing for `NixOS`.
 fn setup_usrbinenv(prefix: &str, env_binary: impl AsRef<Path>) -> Result<()> {
     let usrbin_path = PathBuf::from(prefix).join("usr/bin");
-    fs::create_dir_all(&usrbin_path).context("Failed to create /usr/bin")?;
     atomic_symlink(&env_binary, usrbin_path.join("env"))
 }
 
@@ -105,7 +124,92 @@ fn setup_usrbinenv(prefix: &str, env_binary: impl AsRef<Path>) -> Result<()> {
 ///
 /// `/bin/sh` is an essential part of a Linux system as this path is hardcoded in the `system()` call
 /// from libc. See `man systemd(3)`.
+///
+/// The actual symlink lives in `/usr/bin` and `/bin` is a symlink to `usr/bin`. Otherwise systemd
+/// taints the system with `unmerged-usr`.
 fn setup_binsh(prefix: &str, sh_binary: impl AsRef<Path>) -> Result<()> {
-    let binsh_path = PathBuf::from(prefix).join("bin/sh");
-    atomic_symlink(&sh_binary, binsh_path)
+    let usrbin_path = PathBuf::from(prefix).join("usr/bin");
+    atomic_symlink(&sh_binary, usrbin_path.join("sh"))
+}
+
+/// Make `/bin` a symlink to `usr/bin`.
+///
+/// Older generations created `/bin` as a directory that only contains `sh`. Atomically exchange it
+/// with the symlink so that `/bin/sh` never disappears.
+fn setup_bin_symlink(prefix: &str) -> Result<()> {
+    let bin_path = PathBuf::from(prefix).join("bin");
+
+    if bin_path.is_symlink() || !bin_path.is_dir() {
+        return atomic_symlink("usr/bin", bin_path);
+    }
+
+    let tmp_path = PathBuf::from(prefix).join(".bin.tmp");
+    std::os::unix::fs::symlink("usr/bin", &tmp_path)
+        .with_context(|| format!("Failed to create {}", tmp_path.display()))?;
+    Root::open(prefix)
+        .with_context(|| format!("Failed to open prefix {prefix}"))?
+        .rename(".bin.tmp", "bin", RenameFlags::RENAME_EXCHANGE)
+        .context("Failed to exchange /bin with a symlink")?;
+    // /bin is already migrated at this point, so failing to clean up must not fail the boot.
+    if let Err(err) = fs::remove_file(tmp_path.join("sh")).and_then(|()| fs::remove_dir(&tmp_path))
+    {
+        log::warn!("Failed to remove old /bin at {}: {err}", tmp_path.display());
+    }
+    Ok(())
+}
+
+#[cfg(test)]
+mod tests {
+    use super::*;
+
+    use tempfile::tempdir;
+
+    const SH: &str = "/nix/store/xxx-bash/bin/sh";
+
+    #[test]
+    fn binsh_migrates_bin_dir() -> Result<()> {
+        let prefix = tempdir()?;
+        fs::create_dir(prefix.path().join("bin"))?;
+        std::os::unix::fs::symlink(SH, prefix.path().join("bin/sh"))?;
+
+        let prefix_str = prefix.path().to_str().unwrap();
+        setup_usrbin(prefix_str)?;
+        setup_binsh(prefix_str, SH)?;
+        setup_bin_symlink(prefix_str)?;
+
+        assert_eq!(
+            fs::read_link(prefix.path().join("bin"))?,
+            Path::new("usr/bin")
+        );
+        assert_eq!(
+            fs::read_link(prefix.path().join("usr/bin/sh"))?,
+            Path::new(SH)
+        );
+        assert!(!prefix.path().join(".bin.tmp").exists());
+        Ok(())
+    }
+
+    #[test]
+    fn usrbin_keeps_existing_mode() -> Result<()> {
+        let prefix = tempdir()?;
+        let usrbin = prefix.path().join("usr/bin");
+        fs::create_dir_all(&usrbin)?;
+        fs::set_permissions(&usrbin, fs::Permissions::from_mode(0o700))?;
+
+        setup_usrbin(prefix.path().to_str().unwrap())?;
+
+        assert_eq!(fs::metadata(&usrbin)?.permissions().mode() & 0o777, 0o700);
+        Ok(())
+    }
+
+    #[test]
+    fn usrbin_created_with_mode() -> Result<()> {
+        let prefix = tempdir()?;
+
+        setup_usrbin(prefix.path().to_str().unwrap())?;
+
+        let usrbin = prefix.path().join("usr/bin");
+        assert_eq!(fs::metadata(&usrbin)?.permissions().mode() & 0o777, 0o755);
+        Ok(())
+    }
 }
