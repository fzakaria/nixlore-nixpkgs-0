From: =?utf-8?q?Gabriel_N=C3=BCtzi?= <647437+gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neverest: fix build issue with dependency
Date: Thu, 26 Nov 2026 23:42:40 +0000
Message-ID: <593906.patch.094475a6f247@nixpkgs.nixlore.dev>
In-Reply-To: <593906@nixpkgs.nixlore.dev>
References: <593906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593906/commits/094475a6f24794a5d40d76278a437e07ffd619bc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `email-lib` does not build correctly with the newest Rust 1.99
compiler due to new functions on `File:*` which have precedence.

(cherry picked from commit ce91569ff0e9abd4bc1b65f85e74d493d94fb32f)
---
 .../ne/neverest/email-lib-file-lock.patch     | 38 +++++++++++++++++++
 pkgs/by-name/ne/neverest/package.nix          |  8 ++++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ne/neverest/email-lib-file-lock.patch

diff --git a/pkgs/by-name/ne/neverest/email-lib-file-lock.patch b/pkgs/by-name/ne/neverest/email-lib-file-lock.patch
new file mode 100644
index 000000000000..bb5010dad431
--- /dev/null
+++ b/pkgs/by-name/ne/neverest/email-lib-file-lock.patch
@@ -0,0 +1,38 @@
+diff --git a/src/sync/mod.rs b/src/sync/mod.rs
+index 252e6c9..6d9661e 100644
+--- a/src/sync/mod.rs
++++ b/src/sync/mod.rs
+@@ -425,8 +425,7 @@ where
+             .truncate(true)
+             .open(&left_lock_file_path)
+             .map_err(|err| Error::OpenLockFileError(err, left_lock_file_path.clone()))?;
+-        left_lock_file
+-            .try_lock(FileLockMode::Exclusive)
++        AdvisoryFileLock::try_lock(&left_lock_file, FileLockMode::Exclusive)
+             .map_err(|err| Error::LockFileError(err, left_lock_file_path.clone()))?;
+ 
+         let right_lock_file_path = RUNTIME_DIR.join(format!("{}.lock", self.right_hash));
+@@ -437,8 +436,7 @@ where
+             .truncate(true)
+             .open(&right_lock_file_path)
+             .map_err(|err| Error::OpenLockFileError(err, right_lock_file_path.clone()))?;
+-        right_lock_file
+-            .try_lock(FileLockMode::Exclusive)
++        AdvisoryFileLock::try_lock(&right_lock_file, FileLockMode::Exclusive)
+             .map_err(|err| Error::LockFileError(err, right_lock_file_path.clone()))?;
+ 
+         let mut left_cache_builder = self.get_left_cache_builder()?;
+@@ -530,11 +528,9 @@ where
+         Arc::into_inner(pool).unwrap().close().await;
+ 
+         debug!("unlocking sync files");
+-        left_lock_file
+-            .unlock()
++        AdvisoryFileLock::unlock(&left_lock_file)
+             .map_err(|err| Error::UnlockFileError(err, left_lock_file_path))?;
+-        right_lock_file
+-            .unlock()
++        AdvisoryFileLock::unlock(&right_lock_file)
+             .map_err(|err| Error::UnlockFileError(err, right_lock_file_path))?;
+ 
+         Ok(report)
diff --git a/pkgs/by-name/ne/neverest/package.nix b/pkgs/by-name/ne/neverest/package.nix
index d50f0ac70ac1..b2bca8fb4de9 100644
--- a/pkgs/by-name/ne/neverest/package.nix
+++ b/pkgs/by-name/ne/neverest/package.nix
@@ -30,6 +30,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-K+LKRokfE8i4Huti0aQm4UrpConTcxVwJ2DyeOLjNKA=";
 
+  # TODO: Remove this once email-lib is moved to 0.27.
+  # Rust 1.89 added inherent
+  #  `File::try_lock and File::unlock`, which take
+  # precedence over the `advisory_lock` trait methods # that email-lib calls.
+  postPatch = ''
+    patch -p1 -d "$cargoDepsCopy"/source-registry-0/email-lib-0.24.0 < ${./email-lib-file-lock.patch}
+  '';
+
   nativeBuildInputs = [
     pkg-config
   ]
