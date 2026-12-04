From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] nixos/envfs: make /bin a symlink to usr/bin
Date: Fri, 04 Dec 2026 11:44:16 +0000
Message-ID: <597473.patch.dae7f99c2dfd@nixpkgs.nixlore.dev>
In-Reply-To: <597473@nixpkgs.nixlore.dev>
References: <597473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597473/commits/dae7f99c2dfd1c724d939445cd2caf2912d05b64
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

envfs doesn't need sh or env to start and provides both once mounted,
so tmpfiles can set up /bin and /usr/bin instead, with /bin a symlink
to /usr/bin.
---
 nixos/modules/config/shells-environment.nix   | 49 +++++++++------
 .../system/activation/activation-script.nix   | 15 ++++-
 .../modules/system/activation/nixos-init.nix  |  4 +-
 nixos/modules/tasks/filesystems/envfs.nix     | 59 +++++--------------
 .../appliance-repart-image-verity-store.nix   |  2 +-
 nixos/tests/envfs.nix                         | 20 +++++++
 pkgs/by-name/ni/nixos-init/src/activate.rs    | 58 ++++++++++++++----
 7 files changed, 128 insertions(+), 79 deletions(-)

diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
index 7304eaf880b0..df647931881b 100644
--- a/nixos/modules/config/shells-environment.nix
+++ b/nixos/modules/config/shells-environment.nix
@@ -206,6 +206,18 @@ in
       '';
     };
 
+    environment.createBinSh = lib.mkOption {
+      default = true;
+      type = lib.types.bool;
+      internal = true;
+      description = ''
+        Whether the system creates `/usr/bin`, `/usr/bin/sh` and the
+        `/bin` symlink to `usr/bin` at activation. Set this to `false`
+        for systems without a writable `/usr`, or when a module provides
+        `/usr/bin` itself.
+      '';
+    };
+
     environment.shells = lib.mkOption {
       default = [ ];
       example = lib.literalExpression "[ pkgs.bashInteractive pkgs.zsh ]";
@@ -267,25 +279,24 @@ in
       ''}
     '';
 
-    system.activationScripts.binsh = lib.stringAfter [ "stdio" ] ''
-      # Create the required /bin/sh symlink; otherwise lots of things
-      # (notably the system() function) won't work.
-      # The symlink lives in /usr/bin and /bin is a symlink to usr/bin,
-      # otherwise systemd taints the system with unmerged-usr.
-      mkdir -p /usr/bin
-      chmod 0755 /usr/bin
-      ln -sfn "${cfg.binsh}" /usr/bin/.sh.tmp
-      mv /usr/bin/.sh.tmp /usr/bin/sh # atomically replace /usr/bin/sh
-
-      ln -sfn usr/bin /.bin.tmp
-      if [ -d /bin ] && [ ! -L /bin ]; then
-        mv --exchange --no-target-directory /.bin.tmp /bin
-        rm -f /.bin.tmp/sh
-        rmdir /.bin.tmp
-      else
-        mv --no-target-directory /.bin.tmp /bin # atomically replace /bin
-      fi
-    '';
+    # /bin/sh is required by e.g. system(). /bin is a symlink to usr/bin to
+    # avoid the unmerged-usr taint.
+    system.activationScripts.binsh = lib.stringAfter [ "stdio" ] (
+      lib.optionalString cfg.createBinSh ''
+        mkdir -p -m 0755 /usr/bin
+        ln -sfn "${cfg.binsh}" /usr/bin/.sh.tmp
+        mv /usr/bin/.sh.tmp /usr/bin/sh # atomically replace /usr/bin/sh
+
+        ln -sfn usr/bin /.bin.tmp
+        if [ -d /bin ] && [ ! -L /bin ]; then
+          mv --exchange --no-target-directory /.bin.tmp /bin
+          rm -f /.bin.tmp/sh
+          rmdir /.bin.tmp
+        else
+          mv --no-target-directory /.bin.tmp /bin # atomically replace /bin
+        fi
+      ''
+    );
 
   };
 
diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
index 338fc1911c01..0473ffd8285c 100644
--- a/nixos/modules/system/activation/activation-script.nix
+++ b/nixos/modules/system/activation/activation-script.nix
@@ -241,6 +241,16 @@ in
       '';
     };
 
+    environment.createUsrBinEnv = mkOption {
+      default = true;
+      type = types.bool;
+      internal = true;
+      description = ''
+        Whether the system manages `/usr/bin/env` at activation.
+        Modules that provide `/usr/bin` themselves set this to `false`.
+      '';
+    };
+
     system.build.installBootLoader = mkOption {
       internal = true;
       default = pkgs.writeShellScript "no-bootloader" ''
@@ -284,7 +294,7 @@ in
       "L+ /nix/var/nix/gcroots/current-system - - - - /run/current-system"
     ];
 
-    system.activationScripts.usrbinenv =
+    system.activationScripts.usrbinenv = lib.optionalString config.environment.createUsrBinEnv (
       if config.environment.usrbinenv != null then
         ''
           mkdir -p /usr/bin
@@ -297,7 +307,8 @@ in
           rm -f /usr/bin/env
           if test -d /usr/bin; then rmdir --ignore-fail-on-non-empty /usr/bin; fi
           if test -d /usr; then rmdir --ignore-fail-on-non-empty /usr; fi
-        '';
+        ''
+    );
 
     system.activationScripts.specialfs = ''
       specialMount() {
diff --git a/nixos/modules/system/activation/nixos-init.nix b/nixos/modules/system/activation/nixos-init.nix
index 2ca9949eceba..1838b4330d07 100644
--- a/nixos/modules/system/activation/nixos-init.nix
+++ b/nixos/modules/system/activation/nixos-init.nix
@@ -28,10 +28,10 @@ in
           modprobe_binary = "${pkgs.kmod}/bin/modprobe";
           nix_store_mount_opts = config.boot.nixStoreMountOpts;
         }
-        // lib.optionalAttrs (config.environment.binsh != null) {
+        // lib.optionalAttrs (config.environment.createBinSh && config.environment.binsh != null) {
           sh_binary = config.environment.binsh;
         }
-        // lib.optionalAttrs (config.environment.usrbinenv != null) {
+        // lib.optionalAttrs (config.environment.createUsrBinEnv && config.environment.usrbinenv != null) {
           env_binary = config.environment.usrbinenv;
         }
         // lib.optionalAttrs config.system.etc.overlay.enable {
diff --git a/nixos/modules/tasks/filesystems/envfs.nix b/nixos/modules/tasks/filesystems/envfs.nix
index ceaab153c390..38311ff11a7b 100644
--- a/nixos/modules/tasks/filesystems/envfs.nix
+++ b/nixos/modules/tasks/filesystems/envfs.nix
@@ -12,7 +12,6 @@ let
       device = "none";
       fsType = "envfs";
       options = [
-        "bind-mount=/bin"
         "fallback-path=${
           pkgs.runCommand "fallback-path" { } (
             ''
@@ -26,17 +25,6 @@ let
         "nofail"
       ];
     };
-    # We need to bind-mount /bin to /usr/bin, because otherwise upgrading
-    # from envfs < 1.0.5 will cause having the old envs with no /bin bind mount.
-    # Systemd is smart enough to not mount /bin if it's already mounted.
-    "/bin" = {
-      device = "/usr/bin";
-      fsType = "none";
-      options = [
-        "bind"
-        "nofail"
-      ];
-    };
   };
 in
 {
@@ -71,41 +59,22 @@ in
     # we also want these mounts in virtual machines.
     fileSystems = if config.virtualisation.qemu ? package then lib.mkVMOverride mounts else mounts;
 
-    # We no longer need those when using envfs
-    system.activationScripts.usrbinenv = lib.mkForce "";
-    system.activationScripts.binsh = lib.mkForce "";
+    # envfs provides /usr/bin, including sh and env.
+    environment.createBinSh = false;
+    environment.createUsrBinEnv = false;
 
-    # Disabling the activation scripts above prevents the creation of
-    # 2 directories, which would normally be created just before
-    # switch-root at stage1. This only affects fresh installations or
-    # systems using impermanence/tmpfs root, where these directories
-    # don't persist from a previous activation.
-    boot.initrd.systemd.tmpfiles.settings = {
-      "50-envfs" = {
-        # During switch-root, systemd's base_filesystem_create_fd() creates an
-        # empty /usr. Later at stage2, systemd initialize_runtime() checks
-        # dir_is_empty("/usr/"), which returns 1 for an empty but existing
-        # directory causing a fatal boot failure: "Refusing to run in
-        # unsupported environment where /usr/ is not populated."
-        "/sysroot/usr/bin" = {
-          d = {
-            group = "root";
-            mode = "0755";
-            user = "root";
-          };
-        };
-        # During switch-root, base_filesystem_create_fd() creates a symlink
-        # /bin -> /usr/bin if /bin does not exist. systemd-fstab-generator then
-        # canonicalizes the /bin fstab entry through this symlink, producing a
-        # duplicate usr-bin.mount. Create /bin to avoid this behaviour.
-        "/sysroot/bin" = {
-          d = {
-            group = "root";
-            mode = "0755";
-            user = "root";
-          };
-        };
+    # systemd refuses to boot with an empty /usr. L+ replaces the /bin
+    # directory of older generations.
+    boot.initrd.systemd.tmpfiles.settings."50-envfs" = {
+      "/sysroot/usr/bin".d = {
+        mode = "0755";
+        user = "root";
+        group = "root";
       };
+      "/sysroot/bin"."L+".argument = "usr/bin";
     };
+
+    # Same migration on a switch without reboot.
+    systemd.tmpfiles.settings."50-envfs"."/bin"."L+".argument = "usr/bin";
   };
 }
diff --git a/nixos/tests/appliance-repart-image-verity-store.nix b/nixos/tests/appliance-repart-image-verity-store.nix
index 50bb5327442a..163af42f48f5 100644
--- a/nixos/tests/appliance-repart-image-verity-store.nix
+++ b/nixos/tests/appliance-repart-image-verity-store.nix
@@ -62,7 +62,7 @@
       # don't create /usr/bin/env
       # this would require some extra work on read-only /usr
       # and it is not a strict necessity
-      system.activationScripts.usrbinenv = lib.mkForce "";
+      environment.createUsrBinEnv = false;
     };
 
   nodes.machine = {
diff --git a/nixos/tests/envfs.nix b/nixos/tests/envfs.nix
index 4d334770ae49..6a8330302a36 100644
--- a/nixos/tests/envfs.nix
+++ b/nixos/tests/envfs.nix
@@ -31,6 +31,7 @@ in
         "PATH= /usr/bin/env --version",
         "PATH= test -e /usr/bin/sh",
         "PATH= test -e /usr/bin/env",
+        "PATH= /bin/sh --version",
         # also picks up PATH that was set after execve
         "! /usr/bin/hello",
         "PATH=${pkgs.hello}/bin /usr/bin/hello",
@@ -43,5 +44,24 @@ in
     out = machine.succeed("PATH=${pkgs.bash}/bin ${bashShebang}")
     print(out)
     assert out == "OK\n"
+
+    assert "Tainted" not in machine.succeed("systemctl status")
+
+    with subtest("/bin is a symlink to usr/bin"):
+        machine.succeed("test \"$(readlink /bin)\" = usr/bin")
+
+    with subtest("tmpfiles migrates a /bin directory to a symlink"):
+        machine.succeed("rm /bin && mkdir /bin")
+        machine.succeed("systemctl restart systemd-tmpfiles-resetup.service")
+        machine.succeed("test \"$(readlink /bin)\" = usr/bin")
+        machine.succeed("PATH= /bin/sh --version")
+
+    with subtest("initrd migrates a /bin directory to a symlink"):
+        machine.succeed("rm /bin && mkdir /bin")
+        machine.shutdown()
+        machine.start()
+        machine.wait_until_succeeds("mountpoint -q /usr/bin/")
+        machine.succeed("test \"$(readlink /bin)\" = usr/bin")
+        assert "Tainted" not in machine.succeed("systemctl status")
   '';
 }
diff --git a/pkgs/by-name/ni/nixos-init/src/activate.rs b/pkgs/by-name/ni/nixos-init/src/activate.rs
index 3e9e783c261e..834c8e152fad 100644
--- a/pkgs/by-name/ni/nixos-init/src/activate.rs
+++ b/pkgs/by-name/ni/nixos-init/src/activate.rs
@@ -23,25 +23,40 @@ pub fn activate(prefix: &str, toplevel: impl AsRef<Path>, config: &Config) -> Re
     log::info!("Setting up firmware search paths...");
     setup_firmware_search_path(&config.firmware)?;
 
-    log::info!("Setting up /usr/bin...");
-    setup_usrbin(prefix)?;
+    setup_usr_layout(
+        prefix,
+        config.env_binary.as_deref(),
+        config.sh_binary.as_deref(),
+    )
+}
+
+/// Set up `/usr/bin/env`, `/usr/bin/sh` and the `/bin` symlink.
+///
+/// `/usr` is only touched when at least one of them is configured, so systems without a writable
+/// `/usr` (e.g. verity) or with a `/usr/bin` provided by a filesystem (e.g. envfs) can opt out.
+fn setup_usr_layout(prefix: &str, env_binary: Option<&str>, sh_binary: Option<&str>) -> Result<()> {
+    if env_binary.is_some() || sh_binary.is_some() {
+        log::info!("Setting up /usr/bin...");
+        setup_usrbin(prefix)?;
+    }
 
-    if let Some(env_path) = &config.env_binary {
+    if let Some(env_path) = env_binary {
         log::info!("Setting up /usr/bin/env...");
         setup_usrbinenv(prefix, env_path)?;
     } else {
         log::info!("No env binary provided. Not setting up /usr/bin/env.");
     }
 
-    if let Some(sh_path) = &config.sh_binary {
+    if let Some(sh_path) = sh_binary {
         log::info!("Setting up /bin/sh...");
         setup_binsh(prefix, sh_path)?;
+        log::info!("Setting up /bin...");
+        setup_bin_symlink(prefix)?;
     } else {
         log::info!("No sh binary provided. Not setting up /bin/sh.");
     }
 
-    log::info!("Setting up /bin...");
-    setup_bin_symlink(prefix)
+    Ok(())
 }
 
 /// Create `/usr/bin` if it doesn't exist.
@@ -165,6 +180,7 @@ mod tests {
     use tempfile::tempdir;
 
     const SH: &str = "/nix/store/xxx-bash/bin/sh";
+    const ENV: &str = "/nix/store/xxx-coreutils/bin/env";
 
     #[test]
     fn binsh_migrates_bin_dir() -> Result<()> {
@@ -172,10 +188,7 @@ mod tests {
         fs::create_dir(prefix.path().join("bin"))?;
         std::os::unix::fs::symlink(SH, prefix.path().join("bin/sh"))?;
 
-        let prefix_str = prefix.path().to_str().unwrap();
-        setup_usrbin(prefix_str)?;
-        setup_binsh(prefix_str, SH)?;
-        setup_bin_symlink(prefix_str)?;
+        setup_usr_layout(prefix.path().to_str().unwrap(), None, Some(SH))?;
 
         assert_eq!(
             fs::read_link(prefix.path().join("bin"))?,
@@ -189,6 +202,31 @@ mod tests {
         Ok(())
     }
 
+    #[test]
+    fn no_sh_leaves_usr_and_bin_alone() -> Result<()> {
+        let prefix = tempdir()?;
+
+        setup_usr_layout(prefix.path().to_str().unwrap(), None, None)?;
+
+        assert!(!prefix.path().join("usr").exists());
+        assert!(!prefix.path().join("bin").exists());
+        Ok(())
+    }
+
+    #[test]
+    fn env_only_creates_usrbin() -> Result<()> {
+        let prefix = tempdir()?;
+
+        setup_usr_layout(prefix.path().to_str().unwrap(), Some(ENV), None)?;
+
+        assert_eq!(
+            fs::read_link(prefix.path().join("usr/bin/env"))?,
+            Path::new(ENV)
+        );
+        assert!(!prefix.path().join("bin").exists());
+        Ok(())
+    }
+
     #[test]
     fn usrbin_keeps_existing_mode() -> Result<()> {
         let prefix = tempdir()?;
