From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustup: reach Nix store paths through per-toolchain symlinks
Date: Thu, 26 Nov 2026 06:51:41 +0000
Message-ID: <593462.patch.e1155bdc55ed@nixpkgs.nixlore.dev>
In-Reply-To: <593462@nixpkgs.nixlore.dev>
References: <593462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593462/commits/e1155bdc55ed0b195b295334c52a559ee8afd629
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rustup patches toolchain binaries to use its own dynamic linker and
libraries from the Nix store.  After a rustup update and a garbage
collection those paths are gone, and the toolchain no longer starts.

Patch the binaries to use symlinks inside the toolchain instead.
Rustup points them at its current store paths whenever it runs a
toolchain binary, and registers a GC root for binaries that are
started directly.

Fixes #473661.

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Anders Kaseorg <andersk@mit.edu>
Co-authored-by: Jörg Thalheim <joerg@thalheim.io>
---
 .../0001-dynamically-patchelf-binaries.patch  | 147 ++++++++++++++++--
 .../development/tools/rust/rustup/default.nix |  10 +-
 2 files changed, 137 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/tools/rust/rustup/0001-dynamically-patchelf-binaries.patch b/pkgs/development/tools/rust/rustup/0001-dynamically-patchelf-binaries.patch
index d4aa4e9087ce..8479176feca8 100644
--- a/pkgs/development/tools/rust/rustup/0001-dynamically-patchelf-binaries.patch
+++ b/pkgs/development/tools/rust/rustup/0001-dynamically-patchelf-binaries.patch
@@ -1,20 +1,112 @@
 diff --git a/src/dist/component/package.rs b/src/dist/component/package.rs
-index 28e22f8635..568097ccf0 100644
+index 28e22f8..952a3b6 100644
 --- a/src/dist/component/package.rs
 +++ b/src/dist/component/package.rs
-@@ -132,6 +132,7 @@
+@@ -116,6 +116,8 @@ impl<P: Deref<Target = Path>> DirectoryPackage<P> {
+         let root = self.path.join(actual_name);
+ 
+         let manifest = utils::read_file("package manifest", &root.join("manifest.in"))?;
++        let prefix = target.prefix().path().to_owned();
++        nix_update_links(&prefix, true)?;
+         let mut builder = target.add(name, tx);
+ 
+         for l in manifest.lines() {
+@@ -132,6 +134,7 @@ impl<P: Deref<Target = Path>> DirectoryPackage<P> {
                      } else {
                          builder.move_file(path.clone(), &src_path)?
                      }
-+                    nix_patchelf_if_needed(&target.prefix().path().join(path.clone()))
++                    nix_patchelf_if_needed(&prefix, &prefix.join(path.clone()))
                  }
                  ComponentPartKind::Dir => {
                      if self.copy {
-@@ -154,6 +155,176 @@
+@@ -154,6 +157,258 @@ impl<P: Deref<Target = Path>> DirectoryPackage<P> {
      }
  }
  
-+fn nix_wrap_lld(dest_lld_path: &Path) -> Result<()> {
++/// Symlinks to the Nix store paths that a toolchain's files are patched to
++/// use, so that a later rustup can retarget them to its own store paths.
++const NIX_LINKS_DIR: &str = "lib/rustlib/nix-support";
++
++/// GC roots need a whole store path; rustup's closure covers the other links.
++const NIX_GC_ROOT_LINK: &str = "rustup";
++
++fn nix_links() -> Result<[(&'static str, PathBuf); 3]> {
++    let rustup = std::env::current_exe()
++        .context("failed to locate rustup")?
++        .ancestors()
++        .nth(2)
++        .context("failed to get rustup's installation directory")?
++        .to_owned();
++    Ok([
++        ("ld.so", PathBuf::from("@dynamicLinker@")),
++        ("lib", PathBuf::from("@zlibPath@")),
++        (NIX_GC_ROOT_LINK, rustup),
++    ])
++}
++
++/// Best effort: only binaries run directly, bypassing rustup, need the root.
++fn nix_add_gc_root(link: &Path, target: &Path) {
++    use std::process::{Command, Stdio};
++
++    let registered = Command::new("nix-store")
++        .arg("--add-root")
++        .arg(link)
++        .arg("--realise")
++        .arg(target)
++        .stdout(Stdio::null())
++        .stderr(Stdio::null())
++        .status()
++        .is_ok_and(|status| status.success());
++    if !registered {
++        tracing::debug!("failed to register {link:?} as a GC root");
++    }
++}
++
++fn nix_link_path(toolchain_dir: &Path, name: &str) -> PathBuf {
++    toolchain_dir.join(NIX_LINKS_DIR).join(name)
++}
++
++/// Without `create`, toolchains that predate the symlinks are left alone, as
++/// their files refer to store paths directly.
++pub(crate) fn nix_update_links(toolchain_dir: &Path, create: bool) -> Result<()> {
++    use std::fs;
++    use tracing::debug;
++
++    let dir = toolchain_dir.join(NIX_LINKS_DIR);
++    if create {
++        fs::create_dir_all(&dir).with_context(|| format!("failed to create {dir:?}"))?;
++    } else if !fs::exists(&dir).with_context(|| format!("failed to check {dir:?}"))? {
++        return Ok(());
++    }
++    for (name, target) in nix_links()? {
++        let link = dir.join(name);
++        let old = fs::read_link(&link).ok();
++        if old.as_ref() == Some(&target) {
++            continue;
++        }
++        debug!("pointing {link:?} at {target:?}");
++        // Atomic, as other processes may be using the symlink.
++        let updated = tempfile::Builder::new()
++            .make_in(&dir, |tmp| std::os::unix::fs::symlink(&target, tmp))
++            .and_then(|tmp| Ok(tmp.persist(&link)?))
++            .with_context(|| format!("failed to update {link:?}"));
++        if let Err(err) = updated {
++            // A read-only toolchain keeps working while the old target exists.
++            if create || !link.exists() {
++                return Err(err);
++            }
++            debug!("{err:#}");
++            continue;
++        }
++        // The root refers to `link`, so it survives retargeting.
++        if name == NIX_GC_ROOT_LINK && old.is_none() {
++            nix_add_gc_root(&link, &target);
++        }
++    }
++    Ok(())
++}
++
++fn nix_wrap_lld(toolchain_dir: &Path, dest_lld_path: &Path) -> Result<()> {
 +    use std::fs;
 +    use std::io::Write;
 +    use std::os::unix::fs::PermissionsExt;
@@ -27,12 +119,9 @@ index 28e22f8635..568097ccf0 100644
 +    let mut unwrapped_lld = unwrapped_dir;
 +    unwrapped_lld.push(dest_lld_path.file_name().unwrap());
 +    fs::rename(dest_lld_path, &unwrapped_lld).context("failed to move file")?;
-+    let mut ld_wrapper_path = std::env::current_exe()?
-+        .parent()
-+        .ok_or(anyhow!("failed to get parent directory"))?
-+        .with_file_name("nix-support");
++    let ld_wrapper_path =
++        nix_link_path(toolchain_dir, NIX_GC_ROOT_LINK).join("nix-support/ld-wrapper.sh");
 +    let mut file = fs::File::create(dest_lld_path)?;
-+    ld_wrapper_path.push("ld-wrapper.sh");
 +
 +    let wrapped_script = format!(
 +        "#!/usr/bin/env bash
@@ -50,7 +139,7 @@ index 28e22f8635..568097ccf0 100644
 +    Ok(())
 +}
 +
-+fn nix_patchelf_if_needed(dest_path: &Path) {
++fn nix_patchelf_if_needed(toolchain_dir: &Path, dest_path: &Path) {
 +    use std::fs::File;
 +    use std::os::unix::fs::FileExt;
 +    use tracing::{debug, warn};
@@ -166,10 +255,12 @@ index 28e22f8635..568097ccf0 100644
 +    if elf.has_interp() {
 +        patch_command
 +            .arg("--set-interpreter")
-+            .arg("@dynamicLinker@");
++            .arg(nix_link_path(toolchain_dir, "ld.so"));
 +    }
 +    if Some(std::ffi::OsStr::new("rust-lld")) == dest_path.file_name() || !elf.has_interp() {
-+        patch_command.arg("--add-rpath").arg("@libPath@");
++        patch_command
++            .arg("--add-rpath")
++            .arg(nix_link_path(toolchain_dir, "lib"));
 +    }
 +
 +    debug!("patching {dest_path:?} using patchelf");
@@ -178,7 +269,7 @@ index 28e22f8635..568097ccf0 100644
 +    }
 +
 +    if Some(std::ffi::OsStr::new("ld.lld")) == dest_path.file_name() {
-+        if let Err(err) = nix_wrap_lld(dest_path) {
++        if let Err(err) = nix_wrap_lld(toolchain_dir, dest_path) {
 +            warn!("failed to wrap `ld.lld`: {err:?}");
 +        }
 +    }
@@ -187,3 +278,31 @@ index 28e22f8635..568097ccf0 100644
  /// Handle the async result of io operations
  /// Replaces op.result with Ok(())
  fn filter_result(op: &mut CompletedIo) -> io::Result<()> {
+diff --git a/src/toolchain.rs b/src/toolchain.rs
+index 57ed54a..5c45a7a 100644
+--- a/src/toolchain.rs
++++ b/src/toolchain.rs
+@@ -434,6 +434,10 @@ impl<'a> Toolchain<'a> {
+ 
+     #[cfg_attr(feature="otel", tracing::instrument(err, fields(binary, recursion = self.cfg.process.var("RUST_RECURSION_COUNT").ok())))]
+     fn create_command<T: AsRef<OsStr> + Debug>(&self, binary: T) -> Result<Command, anyhow::Error> {
++        if let LocalToolchainName::Named(ToolchainName::Official(_)) = &self.name {
++            crate::dist::component::nix_update_links(&self.path, false)?;
++        }
++
+         // Create the path to this binary within the current toolchain sysroot
+         let binary = if let Some(binary_str) = binary.as_ref().to_str() {
+             if binary_str.to_lowercase().ends_with(EXE_SUFFIX) {
+diff --git a/src/toolchain/distributable.rs b/src/toolchain/distributable.rs
+index aa06931..c10a564 100644
+--- a/src/toolchain/distributable.rs
++++ b/src/toolchain/distributable.rs
+@@ -205,6 +205,8 @@ impl<'a> DistributableToolchain<'a> {
+         let binary = binary.as_ref();
+         assert!(binary == "cargo" || binary == "cargo.exe");
+ 
++        crate::dist::component::nix_update_links(self.toolchain.path(), false)?;
++
+         let src_file = self
+             .toolchain
+             .path()
diff --git a/pkgs/development/tools/rust/rustup/default.nix b/pkgs/development/tools/rust/rustup/default.nix
index dd0de80f71a0..5a58fb934262 100644
--- a/pkgs/development/tools/rust/rustup/default.nix
+++ b/pkgs/development/tools/rust/rustup/default.nix
@@ -19,9 +19,7 @@
 }:
 
 let
-  libPath = lib.makeLibraryPath [
-    zlib # libz.so.1
-  ];
+  zlibPath = "${lib.getLib zlib}/lib";
 in
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -64,14 +62,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
       {
         CC = stdenv.cc;
         patchelf = patchelf;
-        libPath = "${libPath}";
+        inherit zlibPath;
       }
       ''
         export dynamicLinker=$(cat $CC/nix-support/dynamic-linker)
         substitute ${./0001-dynamically-patchelf-binaries.patch} $out \
           --subst-var patchelf \
           --subst-var dynamicLinker \
-          --subst-var libPath
+          --subst-var zlibPath
       ''
     )
   ];
@@ -110,7 +108,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     done
     popd
 
-    wrapProgram $out/bin/rustup --prefix "LD_LIBRARY_PATH" : "${libPath}"
+    wrapProgram $out/bin/rustup --prefix "LD_LIBRARY_PATH" : "${zlibPath}"
 
     # tries to create .rustup
     mkdir -p "$out/share/"{bash-completion/completions,fish/vendor_completions.d,zsh/site-functions}
