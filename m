From: "Esteve Fernandez" <esteve@apache.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mise: 2026.8.6 -> 2026.9.3
Date: Tue, 08 Sep 2026 15:36:41 +0000
Message-ID: <561305.patch.52148269fa43@nixpkgs.nixlore.dev>
In-Reply-To: <561305@nixpkgs.nixlore.dev>
References: <561305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561305/commits/52148269fa430c669dd075690a153d124f817f32
X-GitHub-Login: esteve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (openai/gpt-5.6-terra)
---
 ...-codesign-for-disabled-notifications.patch | 141 ++++++++++++++++++
 pkgs/by-name/mi/mise/package.nix              |  58 +++++--
 2 files changed, 187 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/by-name/mi/mise/0001-darwin-skip-codesign-for-disabled-notifications.patch

diff --git a/pkgs/by-name/mi/mise/0001-darwin-skip-codesign-for-disabled-notifications.patch b/pkgs/by-name/mi/mise/0001-darwin-skip-codesign-for-disabled-notifications.patch
new file mode 100644
index 000000000000..b2c5b24f9937
--- /dev/null
+++ b/pkgs/by-name/mi/mise/0001-darwin-skip-codesign-for-disabled-notifications.patch
@@ -0,0 +1,141 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Esteve Fernandez <esteve@apache.org>
+Date: Thu, 3 Sep 2026 12:22:43 +0000
+Subject: [PATCH 1/1] build: skip codesign when notification signing is disabled
+
+When notification signing is disabled, avoid invoking the macOS codesign
+binary or embedding its generated resources while preserving signing for
+real identities.
+
+Signed-off-by: Esteve Fernandez <esteve@apache.org>
+---
+ build.rs                            | 35 ++++++++++++++++++++----------------
+ src/system/history/notify/macos.rs | 36 +++++++++++++++++++++++++++++-------
+ 2 files changed, 48 insertions(+), 23 deletions(-)
+
+diff --git a/build.rs b/build.rs
+--- a/build.rs
++++ b/build.rs
+@@ -47,0 +48,1 @@ fn build_notification_helper() -> Result<()> {
++    println!("cargo:rustc-check-cfg=cfg(mise_notification_release_signed)");
+@@ -89,22 +89,24 @@ fn build_notification_helper() -> Result<()> {
+     let identity = env::var("MISE_NOTIFICATION_SIGN_IDENTITY").unwrap_or_else(|_| "-".into());
++    let release_signed = identity != "-";
+     println!(
+         "cargo:rustc-env=MISE_NOTIFICATION_RELEASE_SIGNED={}",
+-        if identity == "-" { "0" } else { "1" }
++        if release_signed { "1" } else { "0" }
+     );
+-    let mut codesign = Command::new("/usr/bin/codesign");
+-    codesign
+-        .args(["--force", "--sign"])
+-        .arg(&identity)
+-        .args(["--identifier", "dev.jdx.mise.notifications"]);
+-    if identity != "-" {
+-        codesign.args(["--options", "runtime", "--timestamp"]);
+-    }
+-    let signed = codesign.arg(&app).output()?;
+-    if !signed.status.success() {
+-        return Err(eyre!(
+-            "failed to sign the macOS notification helper: {}",
+-            String::from_utf8_lossy(&signed.stderr).trim()
+-        ));
+-    }
++    if release_signed {
++        println!("cargo:rustc-cfg=mise_notification_release_signed");
++        let mut codesign = Command::new("/usr/bin/codesign");
++        codesign
++            .args(["--force", "--sign"])
++            .arg(&identity)
++            .args(["--identifier", "dev.jdx.mise.notifications"])
++            .args(["--options", "runtime", "--timestamp"]);
++        let signed = codesign.arg(&app).output()?;
++        if !signed.status.success() {
++            return Err(eyre!(
++                "failed to sign the macOS notification helper: {}",
++                String::from_utf8_lossy(&signed.stderr).trim()
++            ));
++        }
++    }
+     Ok(())
+ }
+diff --git a/src/system/history/notify/macos.rs b/src/system/history/notify/macos.rs
+--- a/src/system/history/notify/macos.rs
++++ b/src/system/history/notify/macos.rs
+@@ -22,1 +22,2 @@
++#[cfg(mise_notification_release_signed)]
+ const CODE_RESOURCES: &[u8] = include_bytes!(concat!(
+@@ -31,10 +31,20 @@
++#[cfg(mise_notification_release_signed)]
++fn bundle_fingerprint() -> String {
++    crate::hash::hash_to_str(&(HELPER, INFO, ICON, CODE_RESOURCES))
++}
++
++#[cfg(not(mise_notification_release_signed))]
++fn bundle_fingerprint() -> String {
++    crate::hash::hash_to_str(&(HELPER, INFO, ICON))
++}
++
+ fn app_path(root: &Path) -> PathBuf {
+     // A versioned directory permits safe replacement without modifying a
+     // running helper. The bundle identifier remains stable across versions.
+-    let fingerprint = crate::hash::hash_to_str(&(HELPER, INFO, ICON, CODE_RESOURCES));
++    let fingerprint = bundle_fingerprint();
+     root.join(fingerprint).join("mise.app")
+ }
+ 
+ fn executable(app: &Path) -> PathBuf {
+     app.join("Contents/MacOS/mise-notify")
+ }
+@@ -42,8 +42,16 @@
+-fn complete(app: &Path) -> bool {
+-    executable(app).is_file()
+-        && app.join("Contents/Info.plist").is_file()
+-        && app.join("Contents/Resources/mise.icns").is_file()
+-        && app.join("Contents/_CodeSignature/CodeResources").is_file()
+-}
++#[cfg(mise_notification_release_signed)]
++fn complete(app: &Path) -> bool {
++    executable(app).is_file()
++        && app.join("Contents/Info.plist").is_file()
++        && app.join("Contents/Resources/mise.icns").is_file()
++        && app.join("Contents/_CodeSignature/CodeResources").is_file()
++}
++
++#[cfg(not(mise_notification_release_signed))]
++fn complete(app: &Path) -> bool {
++    executable(app).is_file()
++        && app.join("Contents/Info.plist").is_file()
++        && app.join("Contents/Resources/mise.icns").is_file()
++}
+ 
+ pub(super) fn notification(title: &str, body: &str) -> Result<Command> {
+@@ -78,14 +78,16 @@
+     let contents = staged.join("Contents");
+     std::fs::create_dir_all(contents.join("MacOS"))?;
+     std::fs::create_dir_all(contents.join("Resources"))?;
++    #[cfg(mise_notification_release_signed)]
+     std::fs::create_dir_all(contents.join("_CodeSignature"))?;
+     std::fs::write(executable(&staged), HELPER)?;
+     std::fs::set_permissions(executable(&staged), std::fs::Permissions::from_mode(0o755))?;
+     std::fs::write(contents.join("Info.plist"), INFO)?;
+     std::fs::write(contents.join("Resources/mise.icns"), ICON)?;
++    #[cfg(mise_notification_release_signed)]
+     std::fs::write(
+         contents.join("_CodeSignature/CodeResources"),
+         CODE_RESOURCES,
+     )?;
+     std::fs::create_dir_all(app.parent().unwrap())?;
+     if app.symlink_metadata().is_ok() {
+@@ -123,10 +123,11 @@
+         );
++        #[cfg(mise_notification_release_signed)]
+         assert!(
+             Command::new("/usr/bin/codesign")
+                 .args(["--verify", "--strict"])
+                 .arg(&app)
+                 .status()
+                 .unwrap()
+                 .success()
+         );
+         assert_eq!(ensure_app(temp.path()).unwrap(), app);
diff --git a/pkgs/by-name/mi/mise/package.nix b/pkgs/by-name/mi/mise/package.nix
index 39253c125873..45409f820add 100644
--- a/pkgs/by-name/mi/mise/package.nix
+++ b/pkgs/by-name/mi/mise/package.nix
@@ -5,33 +5,48 @@
   rustPlatform,
   fetchFromGitHub,
   installShellFiles,
+  writeShellScript,
   coreutils,
   bash,
   direnv,
-  git,
+  gitMinimal,
   pkg-config,
   openssl,
   cmake,
   cacert,
   tzdata,
+  python3,
   usage,
   testers,
   runCommand,
   jq,
 }:
 
+let
+  copyProbe = writeShellScript "mise-copy-probe" ''
+    if [ "$1" = "/bin/cp" ]; then
+      shift
+      set -- "${lib.getExe' coreutils "cp"}" "$@"
+    fi
+    exec ${lib.getExe' coreutils "cp"} "$@"
+  '';
+in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mise";
-  version = "2026.8.6";
+  version = "2026.9.3";
 
   src = fetchFromGitHub {
     owner = "jdx";
     repo = "mise";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dm+cIb6i+npYSIUfxaEi3ohumeT9lXXlQwYREndwZFE=";
+    hash = "sha256-o61fIIVKJrZd36O3sc1O9lEEoHMPH1sryasLXNckLWQ=";
   };
 
-  cargoHash = "sha256-VzRNo2fa4n4oOw27itjFebKpIhSdm8UmI/xdBBJIh9g=";
+  cargoHash = "sha256-22i9pURiN3CGgFRmG4VptpdR1MIryd3sCxtxOx9SMZA=";
+
+  patches = [
+    ./0001-darwin-skip-codesign-for-disabled-notifications.patch
+  ];
 
   nativeBuildInputs = [
     installShellFiles
@@ -47,11 +62,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
       ./src/cli/generate/git_pre_commit.rs \
       ./src/cli/generate/snapshots/*.snap
 
+    substituteInPlace ./src/agecrypt/fixtures/age-plugin-se.py \
+      --replace-fail '#!/usr/bin/env python3' '#!${lib.getExe python3}'
+
     substituteInPlace ./src/test.rs \
       --replace-fail '/usr/bin/env bash' '${lib.getExe bash}'
 
     substituteInPlace ./src/git.rs \
-      --replace-fail '"git"' '"${lib.getExe git}"'
+      --replace-fail '"git"' '"${lib.getExe gitMinimal}"'
 
     substituteInPlace ./src/env_diff.rs \
       --replace-fail '"bash"' '"${lib.getExe bash}"'
@@ -59,13 +77,25 @@ rustPlatform.buildRustPackage (finalAttrs: {
     substituteInPlace ./src/cli/direnv/exec.rs \
       --replace-fail '"env"' '"${lib.getExe' coreutils "env"}"' \
       --replace-fail 'cmd!("direnv"' 'cmd!("${lib.getExe direnv}"'
+
+    substituteInPlace ./src/backend/spm.rs \
+      --replace-fail 'symlink("/bin/cp", bin.join("copy-probe")).unwrap();' 'symlink("${copyProbe}", bin.join("copy-probe")).unwrap();'
+
+    substituteInPlace ./src/cmd.rs \
+      --replace-fail '.env("PATH", "/usr/bin:/bin")' '.env("PATH", "${lib.getBin coreutils}/bin:/usr/bin:/bin")'
+
+    substituteInPlace ./src/inline_command.rs \
+      --replace-fail '.env("PATH", "/usr/bin:/bin")' '.env("PATH", "${lib.getBin coreutils}/bin:/usr/bin:/bin")' \
+      --replace-fail 'Command::new("/bin/sh")' 'Command::new("${lib.getExe' bash "sh"}")'
   '';
 
   nativeCheckInputs = [
     cacert
     cmake
+    coreutils
     # gix spawns git-upload-pack by name in file:// clone tests.
-    git
+    gitMinimal
+    python3
     rustPlatform.bindgenHook
   ];
 
@@ -74,17 +104,25 @@ rustPlatform.buildRustPackage (finalAttrs: {
     NIX_CFLAGS_COMPILE = "-Wno-error";
     # tera date helper tests look up timezone data via TZDIR.
     TZDIR = "${tzdata}/share/zoneinfo";
+  }
+  // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    MISE_NOTIFICATION_SIGN_IDENTITY = "-";
   };
 
   checkFlags = [
     # last_modified will always be different in nix
     "--skip=tera::tests::test_last_modified"
+    # bootstrap node-gyp through aube requires network access
+    "--skip=mise_binary_services_aube_node_gyp_bootstrap_trampoline"
+    # we don't care about brew tests and a lot of them fails here
+    "--skip=system::packages::brew::cask::tests::"
   ]
   ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
     # shell out to macOS system binaries that the darwin sandbox refuses to exec
     "--skip=system::defaults::tests::test_status_missing_keys_are_unset"
-    # we don't care about brew tests and a lot of them fails here
-    "--skip=system::packages::brew::cask::tests::"
+    # macOS's sandbox-exec is unavailable in the macOS Nix sandbox.
+    "--skip=cmd::tests::test_macos_sandbox_preserves_piped_stdin"
+    "--skip=sandbox::macos::tests::"
   ];
 
   cargoTestFlags = [ "--all-features" ];
@@ -97,10 +135,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postInstall = ''
     installManPage ./man/man1/mise.1
 
-    substituteInPlace ./completions/{mise.bash,mise.fish,_mise}  \
-      --replace-fail 'usage &> /dev/null' '${lib.getExe usage} &> /dev/null' \
-      --replace-fail 'usage complete-word' '${lib.getExe usage} complete-word'
-
     installShellCompletion \
       --bash ./completions/mise.bash \
       --fish ./completions/mise.fish \
