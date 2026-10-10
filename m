From: "Tristan Gosselin-Hane" <starcraft66@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] kata-runtime: fix cloud-hypervisor and aarch64 configs, add optional patches
Date: Sat, 10 Oct 2026 14:03:08 +0000
Message-ID: <572500.patch.333f5c23775a@nixpkgs.nixlore.dev>
In-Reply-To: <572500@nixpkgs.nixlore.dev>
References: <572500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572500/commits/333f5c23775af55f3a0746b6fbbb38e794b035b3
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add cloud-hypervisor paths, the aarch64 UEFI firmware for qemu and a
Dragonball root disk workaround on aarch64. Add withDragonball,
patchShadowPaths and vmmUserPool options, the latter two patch the
source and are disabled by default.
---
 pkgs/by-name/ka/kata-runtime/package.nix      | 66 ++++++++++++-
 .../ka/kata-runtime/vmm-user-pool.patch       | 96 +++++++++++++++++++
 2 files changed, 157 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/ka/kata-runtime/vmm-user-pool.patch

diff --git a/pkgs/by-name/ka/kata-runtime/package.nix b/pkgs/by-name/ka/kata-runtime/package.nix
index af1afa232b84..673a3215f088 100644
--- a/pkgs/by-name/ka/kata-runtime/package.nix
+++ b/pkgs/by-name/ka/kata-runtime/package.nix
@@ -1,6 +1,8 @@
 # Derived from https://github.com/colemickens/nixpkgs-kubernetes
 {
+  OVMF,
   callPackage,
+  cloud-hypervisor,
   cmake,
   fetchFromGitHub,
   lib,
@@ -10,8 +12,22 @@
   protobuf,
   qemu_kvm,
   rustPlatform,
+  shadow,
   stdenv,
   virtiofsd,
+  # Build the built-in Dragonball hypervisor.
+  withDragonball ? true,
+  # Replace the hardcoded /usr/sbin/{useradd,userdel,nologin} paths used by
+  # rootless hypervisors with the ones from `shadow`. This patches the source.
+  patchShadowPaths ? false,
+  # Rootless hypervisors normally get a throwaway user from useradd for each
+  # sandbox. Set e.g. `{ prefix = "kata-vmm-"; size = 32; }` to instead pick
+  # one of the users `<prefix>0` .. `<prefix><size - 1>`, which must already
+  # exist, for hosts where /etc/passwd can't be modified at runtime (NixOS with
+  # `users.mutableUsers = false`). An optional `lockDir` sets the directory
+  # holding the lock files (default: /run/kata-vmm-users).
+  # This patches the source.
+  vmmUserPool ? null,
 }:
 
 let
@@ -54,9 +70,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [ openssl ];
 
-  # Use the system OpenSSL rather than building the vendored openssl-src
-  env.OPENSSL_NO_VENDOR = 1;
-
   # cmake is only needed by the zlib-ng build of libz-sys
   dontUseCmakeConfigure = true;
 
@@ -68,15 +81,52 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # https://github.com/NixOS/nixpkgs/issues/25959
   hardeningDisable = [ "fortify" ];
 
+  patches = lib.optional (vmmUserPool != null) ./vmm-user-pool.patch;
+
+  postPatch = lib.optionalString patchShadowPaths ''
+    substituteInPlace src/runtime-rs/crates/hypervisor/src/utils.rs \
+      --replace-fail '&["/usr/sbin/useradd", "/sbin/useradd", "/bin/useradd"]' '&["${lib.getExe' shadow "useradd"}"]' \
+      --replace-fail '&["/usr/sbin/userdel", "/sbin/userdel", "/bin/userdel"]' '&["${lib.getExe' shadow "userdel"}"]' \
+      --replace-fail '&["/usr/sbin/nologin", "/sbin/nologin", "/bin/nologin"]' '&["${lib.getExe' shadow "nologin"}"]'
+  '';
+
+  env = {
+    # Use the system OpenSSL rather than building the vendored openssl-src
+    OPENSSL_NO_VENDOR = 1;
+  }
+  // lib.optionalAttrs (vmmUserPool != null) (
+    {
+      KATA_VMM_USER_POOL_PREFIX = vmmUserPool.prefix;
+      KATA_VMM_USER_POOL_SIZE = toString vmmUserPool.size;
+    }
+    // lib.optionalAttrs (vmmUserPool ? lockDir) {
+      KATA_VMM_USER_POOL_LOCK_DIR = vmmUserPool.lockDir;
+    }
+  );
+
   makeFlags = [
     "PREFIX=${placeholder "out"}"
     "BINDIR=${placeholder "out"}/bin"
     "HYPERVISOR=qemu"
     "LIBC=gnu"
     "QEMUPATH=${qemu_kvm}/bin/${qemuSystemBinary}"
+    "CLHBINDIR=${lib.getBin cloud-hypervisor}/bin"
+    # Upstream doesn't set this on aarch64, which drops the cloud-hypervisor configuration
+    "CLHCMD=cloud-hypervisor"
     # OpenVMM is Azure specific, and the openvmm package is too outdated (0-unstable-2025-03-13) to be used here
     "USE_OPENVMM=false"
-  ];
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isAarch64 [
+    # Upstream sets the aarch64 UEFI firmware for every hypervisor, but cloud-hypervisor
+    # and Dragonball refuse a firmware next to a kernel. It is added back for qemu in installPhase.
+    "FIRMWAREPATH="
+    # Dragonball only has MMIO devices in the aarch64 device tree, so the PCI root
+    # disk never shows up, see https://github.com/kata-containers/kata-containers/issues/13768.
+    # Drop once https://github.com/kata-containers/kata-containers/pull/13769 is released.
+    "VMROOTFSDRIVER_DB=virtio-blk-mmio"
+    "DEFBLOCKSTORAGEDRIVER_DB=virtio-blk-mmio"
+  ]
+  ++ lib.optional (!withDragonball) "USE_BUILTIN_DB=false";
 
   preBuild = ''
     cd src/runtime-rs
@@ -101,7 +151,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
       -e "s!^virtio_fs_daemon.*!virtio_fs_daemon=\"${virtiofsd}/bin/virtiofsd\"!" \
       -e "s!^valid_virtio_fs_daemon_paths.*!valid_virtio_fs_daemon_paths=[\"${qemu_kvm}/libexec/virtiofsd\"]!" \
       "$out/share/defaults/kata-containers/runtime-rs/"configuration-*.toml
-
+  ''
+  + lib.optionalString stdenv.hostPlatform.isAarch64 ''
+    # Cleared with FIRMWAREPATH= above, only qemu gets the UEFI firmware
+    sed -i 's!^firmware = ""!firmware = "${OVMF.fd}/FV/AAVMF_CODE.fd"!' \
+      "$out/share/defaults/kata-containers/runtime-rs/"configuration-qemu*.toml
+  ''
+  + ''
     runHook postInstall
   '';
 
diff --git a/pkgs/by-name/ka/kata-runtime/vmm-user-pool.patch b/pkgs/by-name/ka/kata-runtime/vmm-user-pool.patch
new file mode 100644
index 000000000000..55a67f220a19
--- /dev/null
+++ b/pkgs/by-name/ka/kata-runtime/vmm-user-pool.patch
@@ -0,0 +1,96 @@
+--- a/src/runtime-rs/crates/hypervisor/src/utils.rs
++++ b/src/runtime-rs/crates/hypervisor/src/utils.rs
+@@ -9,7 +9,7 @@
+     fs::{metadata, set_permissions, File, OpenOptions, Permissions},
+     io,
+     os::{
+-        fd::{BorrowedFd, RawFd},
++        fd::{AsRawFd, BorrowedFd, RawFd},
+         unix::fs::{MetadataExt, PermissionsExt},
+     },
+     path::{Path, PathBuf},
+@@ -288,7 +288,72 @@
+     remove_dir_all_if_exists(vmm_user_runtime_dir(uid))
+ }
+
++// Build-time opt-in to pick VMM users from a pre-provisioned pool instead of
++// running useradd/userdel, for hosts whose /etc/passwd is not writable at
++// runtime (e.g. NixOS with immutable users).
++const VMM_USER_POOL_PREFIX: Option<&str> = option_env!("KATA_VMM_USER_POOL_PREFIX");
++const VMM_USER_POOL_SIZE: Option<&str> = option_env!("KATA_VMM_USER_POOL_SIZE");
++const VMM_USER_POOL_LOCK_DIR: Option<&str> = option_env!("KATA_VMM_USER_POOL_LOCK_DIR");
++
++lazy_static! {
++    // Held until the shim, which serves a single sandbox, exits.
++    static ref VMM_USER_POOL_LOCK: std::sync::Mutex<Option<File>> = std::sync::Mutex::new(None);
++}
++
++fn create_vmm_user_from_pool(prefix: &str) -> Result<String> {
++    let size: u32 = VMM_USER_POOL_SIZE
++        .unwrap_or("0")
++        .parse()
++        .context("invalid KATA_VMM_USER_POOL_SIZE")?;
++    let lock_dir = Path::new(VMM_USER_POOL_LOCK_DIR.unwrap_or("/run/kata-vmm-users"));
++    std::fs::create_dir_all(lock_dir)?;
++    set_permissions(lock_dir, Permissions::from_mode(0o700))?;
++
++    for i in 0..size {
++        let name = format!("{}{}", prefix, i);
++        let file = OpenOptions::new()
++            .create(true)
++            .truncate(false)
++            .write(true)
++            .open(lock_dir.join(&name))?;
++        // SAFETY: the fd stays valid for the lifetime of `file`.
++        if unsafe { libc::flock(file.as_raw_fd(), libc::LOCK_EX | libc::LOCK_NB) } != 0 {
++            continue;
++        }
++        let uid = nix::unistd::User::from_name(&name)?
++            .ok_or_else(|| anyhow!("pool user {} does not exist", name))?
++            .uid
++            .as_raw();
++        // A VMM left behind by a crashed shim may still run as this user.
++        if uid_in_use(uid)? {
++            continue;
++        }
++        *VMM_USER_POOL_LOCK.lock().unwrap() = Some(file);
++        return Ok(name);
++    }
++    Err(anyhow!("all {} pooled VMM users are in use", size))
++}
++
++fn uid_in_use(uid: u32) -> Result<bool> {
++    for entry in std::fs::read_dir("/proc")? {
++        let entry = entry?;
++        if !entry.file_name().to_string_lossy().bytes().all(|b| b.is_ascii_digit()) {
++            continue;
++        }
++        if let Ok(m) = metadata(entry.path()) {
++            if m.uid() == uid {
++                return Ok(true);
++            }
++        }
++    }
++    Ok(false)
++}
++
+ pub fn create_vmm_user() -> Result<String> {
++    if let Some(prefix) = VMM_USER_POOL_PREFIX {
++        return create_vmm_user_from_pool(prefix);
++    }
++
+     let useradd_path =
+         first_valid_executable_path(&["/usr/sbin/useradd", "/sbin/useradd", "/bin/useradd"])?;
+     let nologin_path =
+@@ -313,6 +378,11 @@
+ }
+
+ pub fn remove_vmm_user(user: &str) -> Result<()> {
++    if VMM_USER_POOL_PREFIX.is_some() {
++        VMM_USER_POOL_LOCK.lock().unwrap().take();
++        return Ok(());
++    }
++
+     let userdel_path =
+         first_valid_executable_path(&["/usr/sbin/userdel", "/sbin/userdel", "/bin/userdel"])?;
+
