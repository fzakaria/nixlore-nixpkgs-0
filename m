From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reindeer: 2026.10.12.00, preserve NOFILE limits
Date: Tue, 14 Jul 2026 00:31:52 +0000
Message-ID: <541640.patch.c8248d1d9a88@nixpkgs.nixlore.dev>
In-Reply-To: <541640@nixpkgs.nixlore.dev>
References: <541640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541640/commits/c8248d1d9a88c4ec181d21a176045ec98c41d764
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6-luna)
---
 .../re/reindeer/fix-rlimit-lowering.patch     | 92 +++++++++++++++++++
 .../reindeer/missing-registry-checksum.patch  |  8 ++
 pkgs/by-name/re/reindeer/package.nix          | 17 +++-
 3 files changed, 114 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/re/reindeer/fix-rlimit-lowering.patch
 create mode 100644 pkgs/by-name/re/reindeer/missing-registry-checksum.patch

diff --git a/pkgs/by-name/re/reindeer/fix-rlimit-lowering.patch b/pkgs/by-name/re/reindeer/fix-rlimit-lowering.patch
new file mode 100644
index 000000000000..3bc3717ab3f9
--- /dev/null
+++ b/pkgs/by-name/re/reindeer/fix-rlimit-lowering.patch
@@ -0,0 +1,92 @@
+--- a/src/rlimit.rs
++++ b/src/rlimit.rs
+@@ -12,9 +12,88 @@
+ //! `rlimit` crate handles the OPEN_MAX quirk where requesting `RLIM_INFINITY`
+ //! is silently capped at `kern.maxfilesperproc`.
+ 
++#[cfg(target_os = "macos")]
++fn kern_maxfilesperproc() -> std::io::Result<u64> {
++    use std::{
++        io, mem,
++        os::raw::{c_char, c_int, c_void},
++    };
++
++    unsafe extern "C" {
++        fn sysctlbyname(
++            name: *const c_char,
++            oldp: *mut c_void,
++            oldlenp: *mut usize,
++            newp: *mut c_void,
++            newlen: usize,
++        ) -> c_int;
++    }
++
++    let mut value: c_int = 0;
++    let mut length = mem::size_of_val(&value);
++    let result = unsafe {
++        sysctlbyname(
++            b"kern.maxfilesperproc\0".as_ptr().cast(),
++            (&mut value as *mut c_int).cast(),
++            &mut length,
++            std::ptr::null_mut(),
++            0,
++        )
++    };
++    if result == -1 {
++        return Err(io::Error::last_os_error());
++    }
++    if value < 0 {
++        return Err(io::Error::new(
++            io::ErrorKind::InvalidData,
++            "kern.maxfilesperproc was negative",
++        ));
++    }
++    Ok(value as u64)
++}
++
+ pub fn raise_nofile_limit() {
++    if !rlimit::Resource::NOFILE.is_supported() {
++        return;
++    }
++
++    let (before, hard) = match rlimit::Resource::NOFILE.get() {
++        Ok(limits) => limits,
++        Err(err) => {
++            log::warn!("failed to read RLIMIT_NOFILE: {err}");
++            return;
++        }
++    };
++
++    // The helper clamps to kern.maxfilesperproc even when the current soft
++    // limit is already higher, which would lower the existing limit.
++    #[cfg(target_os = "macos")]
++    match kern_maxfilesperproc() {
++        Ok(maximum) if before > maximum => {
++            log::debug!(
++                "RLIMIT_NOFILE soft limit {before} already exceeds kern.maxfilesperproc {maximum}; leaving it unchanged"
++            );
++            return;
++        }
++        Ok(_) => {}
++        Err(err) => {
++            log::warn!(
++                "failed to read kern.maxfilesperproc: {err}; leaving RLIMIT_NOFILE unchanged"
++            );
++            return;
++        }
++    }
++
+     match rlimit::increase_nofile_limit(rlimit::INFINITY) {
+-        Ok(new_limit) => log::debug!("RLIMIT_NOFILE soft limit set to {new_limit}"),
++        Ok(new_limit) if new_limit >= before => {
++            log::debug!("RLIMIT_NOFILE soft limit set to {new_limit}");
++        }
++        Ok(new_limit) => match rlimit::Resource::NOFILE.set(before, hard) {
++            Ok(()) => log::debug!("RLIMIT_NOFILE soft limit restored to {before}"),
++            Err(err) => log::warn!(
++                "RLIMIT_NOFILE soft limit was reduced to {new_limit} and could not be restored to {before}: {err}"
++            ),
++        },
+         Err(err) => log::warn!("failed to raise RLIMIT_NOFILE: {err}"),
+     }
+ }
diff --git a/pkgs/by-name/re/reindeer/missing-registry-checksum.patch b/pkgs/by-name/re/reindeer/missing-registry-checksum.patch
new file mode 100644
index 000000000000..d0a2980528dc
--- /dev/null
+++ b/pkgs/by-name/re/reindeer/missing-registry-checksum.patch
@@ -0,0 +1,8 @@
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -4530,4 +4530,5 @@
+ name = "rustls-native-certs"
+ version = "0.8.3"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "612460d5f7bea540c490b2b6395d8e34a953e52b491accd6c86c8164c5932a63"
+ dependencies = [
diff --git a/pkgs/by-name/re/reindeer/package.nix b/pkgs/by-name/re/reindeer/package.nix
index a21fed03a314..995dabc3349a 100644
--- a/pkgs/by-name/re/reindeer/package.nix
+++ b/pkgs/by-name/re/reindeer/package.nix
@@ -9,16 +9,27 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "reindeer";
-  version = "2026.10.05.00";
+  version = "2026.10.12.00";
 
   src = fetchFromGitHub {
     owner = "facebookincubator";
     repo = "reindeer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZaK2T/v7oVwzzQHsHUiM4hEdpmd7g7yRCRqVIwMCL8k=";
+    hash = "sha256-r2BkgXiuFwI7E5cHQjNs9Rl+EaSMLeFOlWyXMSL1zSM=";
   };
 
-  cargoHash = "sha256-C/3mmSDv9g1rrkJxwBIk6Jb5YBxNRXNi6UEgaguOpmc=";
+  cargoHash = "sha256-Ow9cfa/9oRQJU56Nt6812ThNlapn1on+g1wU+uc6s0g=";
+  cargoPatches = [
+    # The 2026.10.12.00 release omits this registry checksum from Cargo.lock,
+    # which Nix's Cargo vendor fetcher requires.
+    ./missing-registry-checksum.patch
+  ];
+  patches = [
+    # Avoid lowering the existing soft limit when increase_nofile_limit clamps
+    # to kern.maxfilesperproc on macOS; also handle limit-query failures without
+    # panicking during startup.
+    ./fix-rlimit-lowering.patch
+  ];
 
   nativeBuildInputs = [ pkg-config ];
 
