From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] codex: install package layout metadata
Date: Fri, 25 Sep 2026 18:52:46 +0000
Message-ID: <566925.patch.29f74b5c1c11@nixpkgs.nixlore.dev>
In-Reply-To: <566925@nixpkgs.nixlore.dev>
References: <566925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566925/commits/29f74b5c1c113f9d2ccbe325622910dc805a0fcc
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The voice client discovers companion binaries only through an
installed package layout. Source builds lack the distribution metadata,
so install the equivalent metadata beside the Codex binary.

Link rg, and bwrap on Linux, from their immutable Nix store outputs.
Allow only declared dependency roots when the daemon validates the
package; it materializes those file links in the managed copy. Use the
packaged ps path when recording daemon process identity.

A wrapper is redundant and makes the running executable differ from the
manifest entrypoint, preventing daemon startup.

Exercise the packaged daemon startup path on Linux to keep the layout
complete.

Assisted-by: Codex, gpt-5.6-sol high
---
 .../by-name/co/codex/nix-package-layout.patch | 30 +++++++++++
 pkgs/by-name/co/codex/package.nix             | 52 +++++++++++++++----
 .../co/codex/test-app-server-daemon.nix       | 22 ++++++++
 3 files changed, 95 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/by-name/co/codex/nix-package-layout.patch
 create mode 100644 pkgs/by-name/co/codex/test-app-server-daemon.nix

diff --git a/pkgs/by-name/co/codex/nix-package-layout.patch b/pkgs/by-name/co/codex/nix-package-layout.patch
new file mode 100644
index 000000000000..486464dac63a
--- /dev/null
+++ b/pkgs/by-name/co/codex/nix-package-layout.patch
@@ -0,0 +1,30 @@
+diff --git a/app-server-daemon/src/backend/pid.rs b/app-server-daemon/src/backend/pid.rs
+index 22e34d9..298c989 100644
+--- a/app-server-daemon/src/backend/pid.rs
++++ b/app-server-daemon/src/backend/pid.rs
+@@ -732,7 +732,7 @@ async fn read_process_start_time(pid: u32) -> Result<String> {
+
+ #[cfg(unix)]
+ async fn read_process_details(pid: u32) -> Result<(String, String)> {
+-    let output = Command::new("ps")
++    let output = Command::new("@ps@")
+         .args(["-p", &pid.to_string(), "-o", "stat=", "-o", "lstart="])
+         .output()
+         .await
+diff --git a/app-server-daemon/src/prepare_install.rs b/app-server-daemon/src/prepare_install.rs
+index 290ceae..2c3c966 100644
+--- a/app-server-daemon/src/prepare_install.rs
++++ b/app-server-daemon/src/prepare_install.rs
+@@ -373,8 +373,11 @@ fn package_tree(root: &Path, destination: Option<&Path>) -> Result<String> {
+         {
+             continue;
+         }
++        let canonical = path.canonicalize()?;
++        let is_nix_package_file = std::env::split_paths("@packageLinkRoots@")
++            .any(|root| canonical.starts_with(&root) && canonical != root);
+         anyhow::ensure!(
+-            path.canonicalize()?.starts_with(&canonical_root),
++            canonical.starts_with(&canonical_root) || is_nix_package_file,
+             "package link escapes its root"
+         );
+         let metadata = path.metadata()?;
diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
index 5fb12488221a..701ef009c206 100644
--- a/pkgs/by-name/co/codex/package.nix
+++ b/pkgs/by-name/co/codex/package.nix
@@ -18,12 +18,14 @@
     inherit (callPackage ./fetchers.nix { }) fetchLibrustyV8SrcBinding;
   },
   lld,
-  makeBinaryWrapper,
   nix-update-script,
   pkg-config,
   openssl,
+  ps,
+  replaceVars,
   ripgrep,
   versionCheckHook,
+  writeText,
   installShellCompletions ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
   _experimental-update-script-combinators,
 }:
@@ -63,6 +65,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   patches = [
+    # Allow declared store links through daemon package validation.
+    (replaceVars ./nix-package-layout.patch {
+      ps = lib.getExe ps;
+      packageLinkRoots = lib.concatStringsSep ":" (
+        [ (toString (lib.getBin ripgrep)) ]
+        ++ lib.optionals stdenv.hostPlatform.isLinux [ (toString (lib.getBin bubblewrap)) ]
+      );
+    })
     # https://github.com/openai/codex/issues/48195
     ./no-daemon_auto_start.patch
   ];
@@ -80,7 +90,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cmake
     gitMinimal
     installShellFiles
-    makeBinaryWrapper
     pkg-config
   ];
 
@@ -125,19 +134,40 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # the future once this software stabilizes.
   doCheck = false;
 
-  postInstall = lib.optionalString installShellCompletions ''
+  # Metadata enables voice package discovery even without a daemon.
+  # Patch ps and package rg/bwrap directly: a wrapper fails the daemon's
+  # staged-vs-running executable content check.
+  postInstall = ''
+    install -Dm444 \
+      ${
+        writeText "codex-package.json" (
+          builtins.toJSON {
+            layoutVersion = 1;
+            version = finalAttrs.version;
+            target = stdenv.hostPlatform.rust.rustcTarget;
+            variant = "codex";
+            entrypoint = "bin/codex";
+            resourcesDir = "codex-resources";
+          }
+        )
+      } \
+      $out/codex-package.json
+
+    # Daemon validation requires packaged rg/bwrap despite their PATH fallback.
+    install -d $out/codex-path
+    ln -s ${lib.getExe ripgrep} $out/codex-path/rg
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    install -d $out/codex-resources
+    ln -s ${lib.getExe bubblewrap} $out/codex-resources/bwrap
+  ''
+  + lib.optionalString installShellCompletions ''
     installShellCompletion --cmd codex \
       --bash <($out/bin/codex completion bash) \
       --fish <($out/bin/codex completion fish) \
       --zsh <($out/bin/codex completion zsh)
   '';
 
-  postFixup = ''
-    wrapProgram $out/bin/codex --prefix PATH : ${
-      lib.makeBinPath ([ ripgrep ] ++ lib.optionals stdenv.hostPlatform.isLinux [ bubblewrap ])
-    }
-  '';
-
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
@@ -153,6 +183,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ./update-librusty.sh
   ];
 
+  passthru.tests = {
+    app-server-daemon = callPackage ./test-app-server-daemon.nix { codex = finalAttrs.finalPackage; };
+  };
+
   meta = {
     description = "Lightweight coding agent that runs in your terminal";
     homepage = "https://github.com/openai/codex";
diff --git a/pkgs/by-name/co/codex/test-app-server-daemon.nix b/pkgs/by-name/co/codex/test-app-server-daemon.nix
new file mode 100644
index 000000000000..99d08212e3ab
--- /dev/null
+++ b/pkgs/by-name/co/codex/test-app-server-daemon.nix
@@ -0,0 +1,22 @@
+{
+  codex,
+  lib,
+  runCommand,
+}:
+let
+  codexBin = lib.getExe codex;
+in
+runCommand "${codex.name}-app-server-daemon-test"
+  {
+    meta.platforms = lib.platforms.linux;
+  }
+  ''
+    export CODEX_HOME="$TMPDIR/codex-home"
+    mkdir -p "$CODEX_HOME/app-server-daemon"
+    printf '%s\n' '{ "shutdownGraceSeconds": 0 }' > "$CODEX_HOME/app-server-daemon/settings.json"
+
+    ${codexBin} app-server daemon start
+    ${codexBin} app-server daemon stop
+
+    touch $out
+  ''
