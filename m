From: "betaboon" <betaboon@0x80.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] mise: 2026.9.13 -> 2026.9.15
Date: Tue, 22 Sep 2026 18:11:24 +0000
Message-ID: <565961.patch.31d23d25a185@nixpkgs.nixlore.dev>
In-Reply-To: <565961@nixpkgs.nixlore.dev>
References: <565961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565961/commits/31d23d25a185908e1d6dfa2622cb6c9dec771569
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jdx/mise/releases/tag/v2026.9.15

Upstream split mise into a library and a set of workspace crates; most of
the code we patch, and the tests for it, now lives in crates/mise-util.

- Move the git, env_diff, cmd, inline_command and age-plugin-se fixture
  substitutions to crates/mise-util, and the test shebang one to
  src/testing.rs.
- Test mise-util alongside mise. Upstream's test:unit-ci runs the other
  workspace members in a second pass; we run only mise-util, which holds
  the patched code. The remaining members are not patched here.
- mise-util's own tests keep caches under the real $HOME, so point HOME at
  a temporary directory for the check phase.
- Skip two new system::defaults tests that need a running cfprefsd.

Co-Authored-By: Claude Opus 5.5 (1M context) <noreply@anthropic.com>
---
 pkgs/by-name/mi/mise/package.nix | 30 +++++++++++++++++++++---------
 1 file changed, 21 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/mi/mise/package.nix b/pkgs/by-name/mi/mise/package.nix
index 6db9b3e738c6..dcfa739030e3 100644
--- a/pkgs/by-name/mi/mise/package.nix
+++ b/pkgs/by-name/mi/mise/package.nix
@@ -23,16 +23,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mise";
-  version = "2026.9.13";
+  version = "2026.9.15";
 
   src = fetchFromGitHub {
     owner = "jdx";
     repo = "mise";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kl576zWsww9cOOX41e14uDkr5Zcig7Pp/iXmNqBR+lI=";
+    hash = "sha256-atiEHEDKlAfqGdJa46v0z2aTt03CKLHFaEuJ5QKyD0Y=";
   };
 
-  cargoHash = "sha256-QgoMmPXsKCdNnepfYusJza+7z0zQNmaNVzKTw36qesk=";
+  cargoHash = "sha256-i96rOfxrL95T6RHWbFlKhRfzicctp3bbQK7LewT7wIg=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -48,13 +48,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
       ./src/cli/generate/git_pre_commit.rs \
       ./src/cli/generate/snapshots/*.snap
 
-    substituteInPlace ./src/test.rs \
+    substituteInPlace ./src/testing.rs \
       --replace-fail '/usr/bin/env bash' '${lib.getExe bash}'
 
-    substituteInPlace ./src/git.rs \
+    substituteInPlace ./crates/mise-util/src/git.rs \
       --replace-fail '"git"' '"${lib.getExe git}"'
 
-    substituteInPlace ./src/env_diff.rs \
+    substituteInPlace ./crates/mise-util/src/env_diff.rs \
       --replace-fail '"bash"' '"${lib.getExe bash}"'
 
     substituteInPlace ./src/cli/direnv/exec.rs \
@@ -62,14 +62,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail 'cmd!("direnv"' 'cmd!("${lib.getExe direnv}"'
 
     # tests spawn helpers with PATH=/usr/bin:/bin, which is near-empty here
-    substituteInPlace ./src/cmd.rs \
+    substituteInPlace ./crates/mise-util/src/cmd.rs \
       --replace-fail '.env("PATH", "/usr/bin:/bin")' '.env("PATH", "${lib.getBin coreutils}/bin:/usr/bin:/bin")'
 
-    substituteInPlace ./src/inline_command.rs \
+    substituteInPlace ./crates/mise-util/src/inline_command.rs \
       --replace-fail '.env("PATH", "/usr/bin:/bin")' '.env("PATH", "${lib.getBin coreutils}/bin:/usr/bin:/bin")' \
       --replace-fail 'Command::new("/bin/sh")' 'Command::new("${lib.getExe' bash "sh"}")'
 
-    substituteInPlace ./src/agecrypt/fixtures/age-plugin-se.py \
+    substituteInPlace ./crates/mise-util/src/agecrypt/fixtures/age-plugin-se.py \
       --replace-fail '#!/usr/bin/env python3' '#!${lib.getExe python3}'
   '';
 
@@ -118,9 +118,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip"
     "system::defaults::tests::test_host_scopes_are_independent"
     "--skip"
+    "system::defaults::tests::test_host_uuid_names_core_foundation_byhost_files"
+    "--skip"
     "system::defaults::tests::test_nested_value_round_trip"
     "--skip"
     "system::defaults::tests::test_patch_native_round_trip_and_preflight"
+    "--skip"
+    "system::defaults::tests::test_sandboxed_round_trip_writes_container"
     # sandbox-exec is unavailable in the sandbox
     "--skip"
     "sandbox::macos::tests::"
@@ -141,10 +145,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "system_install::tests::archive_boundary"
   ];
 
+  # mise-util's own tests keep their caches under the real $HOME
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
   # every test process resets the same fixed $HOME/cwd
   dontUseCargoParallelTests = true;
 
   cargoTestFlags = [
+    # much of the suite moved into the mise-util workspace crate
+    "--package=mise"
+    "--package=mise-util"
     "--all-features"
     "--no-fail-fast"
   ];
