From: =?utf-8?q?Cl=C3=A9ment_DOUIN?= <clement.douin@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neverest: 1.0.0-beta -> 1.0.0
Date: Thu, 26 Nov 2026 21:44:24 +0000
Message-ID: <593866.patch.3f79972df02f@nixpkgs.nixlore.dev>
In-Reply-To: <593866@nixpkgs.nixlore.dev>
References: <593866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593866/commits/3f79972df02f7e08b881be5e9172b3273889fd5b
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md          |   5 +
 .../ne/neverest/email-lib-file-lock.patch     |  38 ------
 pkgs/by-name/ne/neverest/package.nix          | 121 ++++++++++++------
 3 files changed, 84 insertions(+), 80 deletions(-)
 delete mode 100644 pkgs/by-name/ne/neverest/email-lib-file-lock.patch

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 916ff604df1b..a072cc56efbb 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -12,6 +12,11 @@
 - `mangohud` now names its Vulkan layers as upstream does, `VK_LAYER_MANGOHUD_overlay_x86_64` and `VK_LAYER_MANGOHUD_overlay_x86`, instead of `VK_LAYER_MANGOHUD_overlay_64_x86_64` and `VK_LAYER_MANGOHUD_overlay_32_x86`.
   Configurations that name these layers in `VK_INSTANCE_LAYERS`, `VK_LOADER_LAYERS_ENABLE`, `VK_LOADER_LAYERS_DISABLE` or a Vulkan loader settings file need the new names.
 
+- `neverest` 1.0.0 is a rewrite that brings breaking changes.
+  It syncs mail, contacts and calendars into one shared pimdir store, drops the configuration wizard and the Notmuch backend, and refuses unknown configuration keys.
+  Nothing of a 1.0.0-beta setup is read: start over from the sample configuration installed as `share/doc/neverest/config.sample.toml`, with a new store, then run `neverest sync --init`.
+  See the [release notes](https://github.com/pimalaya/neverest/releases/tag/v1.0.0).
+
 - `nitrotpm-tools` has been updated from 1.1.2 to 2.0.0, which contains several breaking changes:
   - `nitro-tpm-attest` now needs the kernel resource manager `/dev/tpmrm0`, and `TPM_RESOURCE_MANAGER_DEVICE` sets its path.
   - On kernels before 6.3, `nitro-tpm-attest` also needs `/dev/tpm0`, and `TPM_DEVICE` now only sets the path of this device.
diff --git a/pkgs/by-name/ne/neverest/email-lib-file-lock.patch b/pkgs/by-name/ne/neverest/email-lib-file-lock.patch
deleted file mode 100644
index bb5010dad431..000000000000
--- a/pkgs/by-name/ne/neverest/email-lib-file-lock.patch
+++ /dev/null
@@ -1,38 +0,0 @@
-diff --git a/src/sync/mod.rs b/src/sync/mod.rs
-index 252e6c9..6d9661e 100644
---- a/src/sync/mod.rs
-+++ b/src/sync/mod.rs
-@@ -425,8 +425,7 @@ where
-             .truncate(true)
-             .open(&left_lock_file_path)
-             .map_err(|err| Error::OpenLockFileError(err, left_lock_file_path.clone()))?;
--        left_lock_file
--            .try_lock(FileLockMode::Exclusive)
-+        AdvisoryFileLock::try_lock(&left_lock_file, FileLockMode::Exclusive)
-             .map_err(|err| Error::LockFileError(err, left_lock_file_path.clone()))?;
- 
-         let right_lock_file_path = RUNTIME_DIR.join(format!("{}.lock", self.right_hash));
-@@ -437,8 +436,7 @@ where
-             .truncate(true)
-             .open(&right_lock_file_path)
-             .map_err(|err| Error::OpenLockFileError(err, right_lock_file_path.clone()))?;
--        right_lock_file
--            .try_lock(FileLockMode::Exclusive)
-+        AdvisoryFileLock::try_lock(&right_lock_file, FileLockMode::Exclusive)
-             .map_err(|err| Error::LockFileError(err, right_lock_file_path.clone()))?;
- 
-         let mut left_cache_builder = self.get_left_cache_builder()?;
-@@ -530,11 +528,9 @@ where
-         Arc::into_inner(pool).unwrap().close().await;
- 
-         debug!("unlocking sync files");
--        left_lock_file
--            .unlock()
-+        AdvisoryFileLock::unlock(&left_lock_file)
-             .map_err(|err| Error::UnlockFileError(err, left_lock_file_path))?;
--        right_lock_file
--            .unlock()
-+        AdvisoryFileLock::unlock(&right_lock_file)
-             .map_err(|err| Error::UnlockFileError(err, right_lock_file_path))?;
- 
-         Ok(report)
diff --git a/pkgs/by-name/ne/neverest/package.nix b/pkgs/by-name/ne/neverest/package.nix
index b2bca8fb4de9..f710a0a7ee92 100644
--- a/pkgs/by-name/ne/neverest/package.nix
+++ b/pkgs/by-name/ne/neverest/package.nix
@@ -1,75 +1,112 @@
 {
+  aws-lc,
+  buildFeatures ? [ ],
+  buildNoDefaultFeatures ? false,
+  buildPackages,
+  fetchFromGitHub,
+  installManPages ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
+  installShellCompletions ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
+  installShellFiles,
   lib,
+  openssl,
+  pkg-config,
   rustPlatform,
-  fetchFromGitHub,
+  sqlite,
   stdenv,
-  pkg-config,
-  installShellFiles,
-  installShellCompletions ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
-  installManPages ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
-  notmuch,
-  buildNoDefaultFeatures ? false,
-  buildFeatures ? [ ],
+  windows,
 }:
 
+let
+  nativeTls = builtins.elem "native-tls" buildFeatures;
+  rustlsAws = builtins.elem "rustls-aws" buildFeatures;
+
+  # nixpkgs' mingw sqlite fails its pthread probe and compiles
+  # single-threaded, defining no sqlite3_mutex_* rusqlite links against
+  sqlite' =
+    if stdenv.hostPlatform.isWindows then
+      sqlite.overrideAttrs (old: {
+        buildInputs = (old.buildInputs or [ ]) ++ [ windows.pthreads ];
+      })
+    else
+      sqlite;
+
+in
 rustPlatform.buildRustPackage (finalAttrs: {
-  # Learn more about available cargo features at:
-  #  - <https://pimalaya.org/neverest/cli/latest/installation.html#cargo>
-  #  - <https://git.sr.ht/~soywod/neverest-cli/tree/master/item/Cargo.toml#L18>
+  __structuredAttrs = true;
+
   inherit buildNoDefaultFeatures buildFeatures;
 
   pname = "neverest";
-  version = "1.0.0-beta";
+  version = "1.0.0";
+  cargoHash = "sha256-cXSC+Av4YjyFGztUsbDzpMLxB1j/7iIud2+tc2Boduo=";
 
   src = fetchFromGitHub {
     owner = "pimalaya";
     repo = "neverest";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-3PSJyhxrOCiuHUeVHO77+NecnI5fN5EZfPhYizuYvtE=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-h5cISmgzlFOE7YfxVCMBpCZEdPbMZmkQlWCa0q2qHfA=";
   };
 
-  cargoHash = "sha256-K+LKRokfE8i4Huti0aQm4UrpConTcxVwJ2DyeOLjNKA=";
+  # openssl should not be provided by vendors, not even on windows
+  env.OPENSSL_NO_VENDOR = 1;
 
-  # TODO: Remove this once email-lib is moved to 0.27.
-  # Rust 1.89 added inherent
-  #  `File::try_lock and File::unlock`, which take
-  # precedence over the `advisory_lock` trait methods # that email-lib calls.
-  postPatch = ''
-    patch -p1 -d "$cargoDepsCopy"/source-registry-0/email-lib-0.24.0 < ${./email-lib-file-lock.patch}
-  '';
+  # pkg-config hands the linker libsqlite3 but no rpath, leaving a binary that
+  # cannot find it: not in postInstall, which runs it, nor once installed.
+  env.NIX_LDFLAGS = "-rpath " + lib.getLib sqlite' + "/lib";
 
   nativeBuildInputs = [
     pkg-config
-  ]
-  ++ lib.optional (installManPages || installShellCompletions) installShellFiles;
+    installShellFiles
+  ];
 
-  buildInputs = lib.optional (builtins.elem "notmuch" buildFeatures) notmuch;
-
-  # TODO: unit tests temporarily broken, remove this line for the next
-  # beta.2 release
-  doCheck = false;
+  buildInputs = [
+    sqlite'
+  ]
+  ++ lib.optional nativeTls openssl
+  ++ lib.optional rustlsAws aws-lc;
 
   postInstall =
-    lib.optionalString installManPages ''
-      mkdir -p $out/man
-      $out/bin/neverest man $out/man
-      installManPage $out/man/*
+    let
+      exe =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out/bin/neverest"
+        else
+          lib.getExe buildPackages.neverest;
+    in
+    ''
+      mkdir -p $out/share/{completions,man,schemas}
+      install -Dm644 config.sample.toml "$out"/share/doc/neverest/config.sample.toml
+      ${exe} manual -d "$out"/share/man
+      ${exe} completion -d "$out"/share/completions bash elvish fish powershell zsh
+      ${exe} json-schema -d "$out"/share/schemas
+    ''
+    + lib.optionalString installManPages ''
+      installManPage "$out"/share/man/*
     ''
     + lib.optionalString installShellCompletions ''
       installShellCompletion --cmd neverest \
-        --bash <($out/bin/neverest completion bash) \
-        --fish <($out/bin/neverest completion fish) \
-        --zsh <($out/bin/neverest completion zsh)
+        --bash "$out"/share/completions/neverest.bash \
+        --fish "$out"/share/completions/neverest.fish \
+        --zsh "$out"/share/completions/_neverest
     '';
 
+  # disable impure integration tests: they open sockets against live servers
+  cargoTestFlags = [ "--bins" ];
+
+  # some unit tests require network, should be fixed for next release
+  __darwinAllowLocalNetworking = true;
+
   meta = {
-    description = "CLI to synchronize, backup and restore emails";
+    description = "CLI to synchronize mails, contacts and calendars";
     mainProgram = "neverest";
-    homepage = "https://pimalaya.org/neverest/cli/v${finalAttrs.version}/";
-    changelog = "https://git.sr.ht/~soywod/neverest-cli/tree/v${finalAttrs.version}/item/CHANGELOG.md";
-    license = lib.licenses.mit;
+    homepage = "https://github.com/pimalaya/neverest";
+    changelog = "https://github.com/pimalaya/neverest/releases/tag/${finalAttrs.src.tag}";
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [ soywod ];
-    # last successful hydra build on darwin was in 2025
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
