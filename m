From: "aki05162525" <156570014+aki05162525@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mise: 2026.10.3 -> 2026.10.17
Date: Thu, 22 Oct 2026 07:54:33 +0000
Message-ID: <577218.patch.2ac163ef4ba1@nixpkgs.nixlore.dev>
In-Reply-To: <577218@nixpkgs.nixlore.dev>
References: <577218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577218/commits/2ac163ef4ba1c0b94e3b93411c16d2c316d70675
X-GitHub-Login: aki05162525
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This release stops trusting the eight compromised eMudhra intermediate CA
certificates in the embedded npm backend, by bumping webpki-root-certs to
1.0.10 and rustls-webpki to 0.103.16 (https://github.com/jdx/mise/pull/14781).

Release notes: https://github.com/jdx/mise/releases/tag/v2026.10.17

Skip four new tests that fail in the Linux sandbox: three copy sleep from
/usr/bin or /bin, and one runs a fake hdiutil with a #!/bin/bash shebang.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/mi/mise/package.nix | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mi/mise/package.nix b/pkgs/by-name/mi/mise/package.nix
index 9e283341fc49..be4b4cb7369a 100644
--- a/pkgs/by-name/mi/mise/package.nix
+++ b/pkgs/by-name/mi/mise/package.nix
@@ -7,6 +7,7 @@
   installShellFiles,
   coreutils,
   bash,
+  darwin,
   direnv,
   git,
   pkg-config,
@@ -24,16 +25,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mise";
-  version = "2026.10.3";
+  version = "2026.10.17";
 
   src = fetchFromGitHub {
     owner = "jdx";
     repo = "mise";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-w9d/S1+4JBBWmZoLpVU1I4OiRJNGXSIoRHvtAkoR5Y0=";
+    hash = "sha256-3JBs2i+07hY27EpIrmbMu7D5p6rGV6wuerilx0BECjw=";
   };
 
-  cargoHash = "sha256-gkCta9qiXKUmUnp6FfLStE5IM6ax/nmjMzQ+SDNg77U=";
+  cargoHash = "sha256-94BNmTVcJoY9ujO7boBzxMxaMy2tjLzpD+s+RLJxBEs=";
 
   nativeBuildInputs = [
     cmake
@@ -83,6 +84,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     python3
     rustPlatform.bindgenHook
     writableTmpDirAsHomeHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # lists_every_process_on_macos compares against `ps -A`
+    darwin.ps
   ];
 
   env = {
@@ -134,17 +139,26 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "cmd::tests::test_macos_sandbox_preserves_piped_stdin"
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
-    # un_dmg shells out to hdiutil
+    # fake hdiutil scripts use /bin/bash, which the Linux sandbox does not provide
     "--skip"
     "file::tests::links::un_dmg_accepts_license_and_extracts_app"
     "--skip"
     "file::tests::links::un_dmg_extracts_app_without_license"
+    "--skip"
+    "file::tests::links::un_dmg_detaches_image_left_attached_by_interrupted_run"
     # the copy probe symlinks /bin/cp, which the sandbox does not provide
     "--skip"
     "backend::spm::tests::test_inline_install_command_uses_install_environment"
     # chmods setuid, which the sandbox refuses
     "--skip"
     "system_install::tests::archive_boundary"
+    # copy sleep from /usr/bin or /bin, which the sandbox does not provide
+    "--skip"
+    "toolset::running::tests::finds_a_process_by_its_executable"
+    "--skip"
+    "toolset::running::tests::finds_a_process_through_a_symlinked_install_path"
+    "--skip"
+    "toolset::running::tests::matches_whole_path_components"
   ];
 
   # every test process resets the same fixed $HOME/cwd
