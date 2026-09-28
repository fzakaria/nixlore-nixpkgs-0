From: "Dave Seddon" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mise: 2026.8.6 -> 2026.9.15
Date: Mon, 28 Sep 2026 16:42:56 +0000
Message-ID: <567937.patch.37f1b3ce594e@nixpkgs.nixlore.dev>
In-Reply-To: <567937@nixpkgs.nixlore.dev>
References: <567937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567937/commits/37f1b3ce594e58c84c464ecfa7ef2958bc77eb02
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jdx/mise/releases/tag/v2026.9.15

The 2026.9.x releases split mise into a library plus a thin CLI (new
mise-util / mise-settings / ... workspace crates), which moved several of
the patched call sites and changed the completions, so package.nix needed
more than a version + hash bump:

- The runtime git and bash spawns moved into the mise-util crate and now
  resolve via PATH, so the old src/git.rs and src/env_diff.rs string
  substitutions no longer apply. Wrap the binary with makeBinaryWrapper to
  put nixpkgs' git and bash on its PATH instead, so they are available on
  NixOS. env + direnv are still pinned via src/cli/direnv/exec.rs.

- Completions no longer shell out to a separate usage binary (they embed
  mise __complete_word__), so drop the usage rewrite in postInstall and
  install the completions as-is.

- Drop the removed snapshots/*.snap patchShebangs target and the moved
  src/test.rs bash substitution.

- Skip tests that fail in the build sandbox: brew-cask trust check, a
  privileged filesystem op, the Swift-toolchain spm test, and the node-gyp
  bootstrap trampoline on all platforms; the macOS `defaults` tests on
  darwin. Verified by building, including the full checkPhase, on
  x86_64-linux, aarch64-darwin, and aarch64-linux.

Assisted-by: Claude Code (Claude Opus 4.8)
---
 pkgs/by-name/mi/mise/package.nix | 58 +++++++++++++++++++-------------
 1 file changed, 35 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/mi/mise/package.nix b/pkgs/by-name/mi/mise/package.nix
index 39253c125873..de28e4160f61 100644
--- a/pkgs/by-name/mi/mise/package.nix
+++ b/pkgs/by-name/mi/mise/package.nix
@@ -5,6 +5,7 @@
   rustPlatform,
   fetchFromGitHub,
   installShellFiles,
+  makeBinaryWrapper,
   coreutils,
   bash,
   direnv,
@@ -22,19 +23,20 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mise";
-  version = "2026.8.6";
+  version = "2026.9.15";
 
   src = fetchFromGitHub {
     owner = "jdx";
     repo = "mise";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dm+cIb6i+npYSIUfxaEi3ohumeT9lXXlQwYREndwZFE=";
+    hash = "sha256-atiEHEDKlAfqGdJa46v0z2aTt03CKLHFaEuJ5QKyD0Y=";
   };
 
-  cargoHash = "sha256-VzRNo2fa4n4oOw27itjFebKpIhSdm8UmI/xdBBJIh9g=";
+  cargoHash = "sha256-i96rOfxrL95T6RHWbFlKhRfzicctp3bbQK7LewT7wIg=";
 
   nativeBuildInputs = [
     installShellFiles
+    makeBinaryWrapper
     pkg-config
   ];
 
@@ -44,24 +46,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
     patchShebangs --build \
       ./test/data/plugins/**/bin/* \
       ./src/fake_asdf.rs \
-      ./src/cli/generate/git_pre_commit.rs \
-      ./src/cli/generate/snapshots/*.snap
-
-    substituteInPlace ./src/test.rs \
-      --replace-fail '/usr/bin/env bash' '${lib.getExe bash}'
-
-    substituteInPlace ./src/git.rs \
-      --replace-fail '"git"' '"${lib.getExe git}"'
-
-    substituteInPlace ./src/env_diff.rs \
-      --replace-fail '"bash"' '"${lib.getExe bash}"'
+      ./src/cli/generate/git_pre_commit.rs
 
+    # env + direnv are still invoked by name from the top-level crate; pin them.
+    # (The git and bash spawns moved into the mise-util crate in 2026.9.x and now
+    # resolve via PATH — they are provided at runtime by the wrapper below.)
     substituteInPlace ./src/cli/direnv/exec.rs \
       --replace-fail '"env"' '"${lib.getExe' coreutils "env"}"' \
       --replace-fail 'cmd!("direnv"' 'cmd!("${lib.getExe direnv}"'
   '';
 
   nativeCheckInputs = [
+    bash
     cacert
     cmake
     # gix spawns git-upload-pack by name in file:// clone tests.
@@ -79,12 +75,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
   checkFlags = [
     # last_modified will always be different in nix
     "--skip=tera::tests::test_last_modified"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
-    # shell out to macOS system binaries that the darwin sandbox refuses to exec
-    "--skip=system::defaults::tests::test_status_missing_keys_are_unset"
-    # we don't care about brew tests and a lot of them fails here
+    # brew cask tests refuse to operate through the sandbox's "untrusted" root
+    # directory (and are macOS-oriented anyway); we don't test brew here.
     "--skip=system::packages::brew::cask::tests::"
+    # performs a privileged filesystem operation the build sandbox forbids (EPERM).
+    "--skip=system_install::tests::archive_boundary"
+    # shells out to the Swift toolchain, which is unavailable in the sandbox.
+    "--skip=backend::spm::tests::test_inline_install_command_uses_install_environment"
+    # runs the built mise binary to write a node-gyp trampoline, which the build
+    # sandbox blocks (EACCES).
+    "--skip=mise_binary_services_aube_node_gyp_bootstrap_trampoline"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # exercise the macOS `defaults` binary and per-user containers, which the
+    # darwin sandbox refuses to exec / write to.
+    "--skip=system::defaults::tests::"
   ];
 
   cargoTestFlags = [ "--all-features" ];
@@ -97,10 +102,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postInstall = ''
     installManPage ./man/man1/mise.1
 
-    substituteInPlace ./completions/{mise.bash,mise.fish,_mise}  \
-      --replace-fail 'usage &> /dev/null' '${lib.getExe usage} &> /dev/null' \
-      --replace-fail 'usage complete-word' '${lib.getExe usage} complete-word'
-
     installShellCompletion \
       --bash ./completions/mise.bash \
       --fish ./completions/mise.fish \
@@ -108,6 +109,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
     mkdir -p $out/lib/mise
     touch $out/lib/mise/.disable-self-update
+
+    # mise shells out to git (plugin/repo operations) and bash (env_diff sources
+    # scripts through it). Since 2026.9.x these resolve via PATH from the mise-util
+    # crate, so ensure nixpkgs' git and bash are on mise's PATH.
+    wrapProgram $out/bin/mise \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          git
+          bash
+        ]
+      }
   '';
 
   passthru = {
