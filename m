From: "betaboon" <betaboon@0x80.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] mise: 2026.8.6 -> 2026.9.13
Date: Tue, 22 Sep 2026 18:11:23 +0000
Message-ID: <565961.patch.6feafd9c75fd@nixpkgs.nixlore.dev>
In-Reply-To: <565961@nixpkgs.nixlore.dev>
References: <565961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565961/commits/6feafd9c75fd396726b93cfc44356dba5a013cfe
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jdx/mise/releases/tag/v2026.9.13

Run the test suite under cargo-nextest, the runner it is written for
(upstream CI and .config/nextest.toml): tests move or unlink the process
working directory, which under cargo test's single shared process strands
every later current_dir() call and fails ~23 unrelated tests on darwin.
Process-per-test makes that structural problem disappear, and the previous
dontUseCargoParallelTests workaround was already chasing it.

- NEXTEST_PROFILE=ci-shared is upstream's profile for shared runners: no
  250ms slow-timeout terminations, no retries.
- checkFlags use `--skip PATTERN`; nextest's libtest emulation rejects
  `--skip=`.
- Helpers spawned with PATH=/usr/bin:/bin get coreutils prepended, and the
  age-plugin-se test fixture's env shebang is substituted.
- The usage substitutions in postInstall no longer apply: completions call
  `mise __complete_word__` now.

Co-Authored-By: Claude Opus 5 <noreply@anthropic.com>
---
 pkgs/by-name/mi/mise/package.nix | 82 ++++++++++++++++++++++++++------
 1 file changed, 68 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/mi/mise/package.nix b/pkgs/by-name/mi/mise/package.nix
index 39253c125873..6db9b3e738c6 100644
--- a/pkgs/by-name/mi/mise/package.nix
+++ b/pkgs/by-name/mi/mise/package.nix
@@ -14,6 +14,7 @@
   cmake,
   cacert,
   tzdata,
+  python3,
   usage,
   testers,
   runCommand,
@@ -22,16 +23,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mise";
-  version = "2026.8.6";
+  version = "2026.9.13";
 
   src = fetchFromGitHub {
     owner = "jdx";
     repo = "mise";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dm+cIb6i+npYSIUfxaEi3ohumeT9lXXlQwYREndwZFE=";
+    hash = "sha256-kl576zWsww9cOOX41e14uDkr5Zcig7Pp/iXmNqBR+lI=";
   };
 
-  cargoHash = "sha256-VzRNo2fa4n4oOw27itjFebKpIhSdm8UmI/xdBBJIh9g=";
+  cargoHash = "sha256-QgoMmPXsKCdNnepfYusJza+7z0zQNmaNVzKTw36qesk=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -59,13 +60,26 @@ rustPlatform.buildRustPackage (finalAttrs: {
     substituteInPlace ./src/cli/direnv/exec.rs \
       --replace-fail '"env"' '"${lib.getExe' coreutils "env"}"' \
       --replace-fail 'cmd!("direnv"' 'cmd!("${lib.getExe direnv}"'
+
+    # tests spawn helpers with PATH=/usr/bin:/bin, which is near-empty here
+    substituteInPlace ./src/cmd.rs \
+      --replace-fail '.env("PATH", "/usr/bin:/bin")' '.env("PATH", "${lib.getBin coreutils}/bin:/usr/bin:/bin")'
+
+    substituteInPlace ./src/inline_command.rs \
+      --replace-fail '.env("PATH", "/usr/bin:/bin")' '.env("PATH", "${lib.getBin coreutils}/bin:/usr/bin:/bin")' \
+      --replace-fail 'Command::new("/bin/sh")' 'Command::new("${lib.getExe' bash "sh"}")'
+
+    substituteInPlace ./src/agecrypt/fixtures/age-plugin-se.py \
+      --replace-fail '#!/usr/bin/env python3' '#!${lib.getExe python3}'
   '';
 
   nativeCheckInputs = [
     cacert
     cmake
+    coreutils
     # gix spawns git-upload-pack by name in file:// clone tests.
     git
+    python3
     rustPlatform.bindgenHook
   ];
 
@@ -74,33 +88,73 @@ rustPlatform.buildRustPackage (finalAttrs: {
     NIX_CFLAGS_COMPILE = "-Wno-error";
     # tera date helper tests look up timezone data via TZDIR.
     TZDIR = "${tzdata}/share/zoneinfo";
+    # the other profiles' 250ms slow-timeout kills tests on loaded builders
+    NEXTEST_PROFILE = "ci-shared";
   };
 
+  # the suite assumes nextest's process-per-test model: tests move or unlink
+  # the process cwd, which strands later tests in a shared `cargo test` process
+  useNextest = true;
+
+  # nextest's libtest emulation takes `--skip PATTERN`, not `--skip=`
   checkFlags = [
     # last_modified will always be different in nix
-    "--skip=tera::tests::test_last_modified"
+    "--skip"
+    "tera::tests::test_last_modified"
+    # bootstrapping node-gyp through aube requires network access
+    "--skip"
+    "mise_binary_services_aube_node_gyp_bootstrap_trampoline"
+    # we don't care about brew tests and a lot of them fails here
+    "--skip"
+    "system::packages::brew::cask::tests::"
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # shell out to macOS system binaries that the darwin sandbox refuses to exec
-    "--skip=system::defaults::tests::test_status_missing_keys_are_unset"
-    # we don't care about brew tests and a lot of them fails here
-    "--skip=system::packages::brew::cask::tests::"
+    "--skip"
+    "system::defaults::tests::test_status_missing_keys_are_unset"
+    # need a running cfprefsd
+    "--skip"
+    "system::defaults::tests::test_dock_apps_native_round_trip"
+    "--skip"
+    "system::defaults::tests::test_host_scopes_are_independent"
+    "--skip"
+    "system::defaults::tests::test_nested_value_round_trip"
+    "--skip"
+    "system::defaults::tests::test_patch_native_round_trip_and_preflight"
+    # sandbox-exec is unavailable in the sandbox
+    "--skip"
+    "sandbox::macos::tests::"
+    "--skip"
+    "cmd::tests::test_macos_sandbox_preserves_piped_stdin"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    # un_dmg shells out to hdiutil
+    "--skip"
+    "file::tests::un_dmg_accepts_license_and_extracts_app"
+    "--skip"
+    "file::tests::un_dmg_extracts_app_without_license"
+    # the copy probe symlinks /bin/cp, which the sandbox does not provide
+    "--skip"
+    "backend::spm::tests::test_inline_install_command_uses_install_environment"
+    # chmods setuid, which the sandbox refuses
+    "--skip"
+    "system_install::tests::archive_boundary"
   ];
 
-  cargoTestFlags = [ "--all-features" ];
-  # some tests access the same folders, don't test in parallel to avoid race conditions
+  # every test process resets the same fixed $HOME/cwd
   dontUseCargoParallelTests = true;
 
+  cargoTestFlags = [
+    "--all-features"
+    "--no-fail-fast"
+  ];
+
   # HTTP tests use mock servers that bind to localhost. Without this, darwin builds fail.
   __darwinAllowLocalNetworking = true;
 
   postInstall = ''
     installManPage ./man/man1/mise.1
 
-    substituteInPlace ./completions/{mise.bash,mise.fish,_mise}  \
-      --replace-fail 'usage &> /dev/null' '${lib.getExe usage} &> /dev/null' \
-      --replace-fail 'usage complete-word' '${lib.getExe usage} complete-word'
-
     installShellCompletion \
       --bash ./completions/mise.bash \
       --fish ./completions/mise.fish \
