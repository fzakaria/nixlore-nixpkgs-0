From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nh: 4.2.0 -> 4.3.0
Date: Sat, 14 Mar 2026 00:22:23 +0000
Message-ID: <499714.patch.89f8f404f90f@nixpkgs.nixlore.dev>
In-Reply-To: <499714@nixpkgs.nixlore.dev>
References: <499714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499714/commits/89f8f404f90f4d91341a5133f072405746eab504
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/nix-community/nh/blob/v4.3.0/CHANGELOG.md

(cherry picked from commit 309ec5a5926ae5152cd1981729882fd3fdbbc033)
---
 pkgs/by-name/nh/nh/package.nix | 94 +++++++++++++++++++++++++---------
 1 file changed, 69 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/nh/nh/package.nix b/pkgs/by-name/nh/nh/package.nix
index 506fb26c03bc..0b3a91c8c67e 100644
--- a/pkgs/by-name/nh/nh/package.nix
+++ b/pkgs/by-name/nh/nh/package.nix
@@ -5,10 +5,11 @@
   installShellFiles,
   makeBinaryWrapper,
   fetchFromGitHub,
-  fetchpatch,
   nix-update-script,
   nix-output-monitor,
   buildPackages,
+  sudo,
+  versionCheckHook,
 }:
 let
   runtimeDeps = [
@@ -17,53 +18,96 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nh";
-  version = "4.2.0"; # Did you remove the patch below (and this comment)?
+  version = "4.3.0";
 
   src = fetchFromGitHub {
     owner = "nix-community";
     repo = "nh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6n5SVO8zsdVTD691lri7ZcO4zpqYFU8GIvjI6dbxkA8=";
+    hash = "sha256-A3bEBKJlWYqsw41g4RaTwSLUWq8Mw/zz4FpMj4Lua+c=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/nix-community/nh/commit/8bf323483166797a204579a43ed8810113eb128c.patch";
-      hash = "sha256-hg0LgDPjiPWR+1DRzqORv6QPlrds7ys4PTDXFw6PUoI=";
-    })
-  ];
-
   strictDeps = true;
 
+  cargoBuildFlags = [
+    "-p"
+    "nh"
+    "-p"
+    "xtask"
+  ];
+
   nativeBuildInputs = [
     installShellFiles
     makeBinaryWrapper
   ];
 
-  postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
-    let
-      emulator = stdenv.hostPlatform.emulator buildPackages;
-    in
-    ''
-      mkdir completions
+  # pkgs.sudo is not available on the Darwin platform, and thus breaks build
+  # if added to nativeCheckInputs. We must manually disable the tests that
+  # *require* it, because they will fail when sudo is missing.
+  nativeCheckInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [ sudo ];
+  checkFlags = [
+    # These do not work in Nix's sandbox
+    "--skip"
+    "test_get_build_image_variants_expression"
+    "--skip"
+    "test_get_build_image_variants_file"
+    "--skip"
+    "test_get_build_image_variants_flake"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Tests that require sudo in PATH (not available on Darwin)
+    "--skip"
+    "test_build_sudo_cmd_basic"
+    "--skip"
+    "test_build_sudo_cmd_with_preserve_vars"
+    "--skip"
+    "test_build_sudo_cmd_with_preserve_vars_disabled"
+    "--skip"
+    "test_build_sudo_cmd_with_set_vars"
+    "--skip"
+    "test_build_sudo_cmd_force_no_stdin"
+    "--skip"
+    "test_build_sudo_cmd_with_remove_vars"
+    "--skip"
+    "test_build_sudo_cmd_with_askpass"
+    "--skip"
+    "test_build_sudo_cmd_env_added_once"
+    "--skip"
+    "test_elevation_strategy_passwordless_resolves"
+    "--skip"
+    "test_build_sudo_cmd_with_nix_config_spaces"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
 
-      for shell in bash zsh fish; do
-        NH_NO_CHECKS=1 ${emulator} $out/bin/nh completions $shell > completions/nh.$shell
-      done
+  postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) ''
+    # Run both shell completion and manpage generation tasks. Unlike the
+    # fine-grained variants, the 'dist' command doesn't allow specifying the
+    # path but that's fine, because we can simply install them from the implicit
+    # output directories.
+    $out/bin/xtask dist
 
-      installShellCompletion completions/*
+    # The dist task above should've created
+    #  1. Shell completions in comp/
+    #  2. The NH manpage (nh.1) in man/
+    # Let's install those.
+    # The important thing to note here is that installShellCompletion cannot
+    # actually load *all* shell completions we generate with 'xtask dist'.
+    # Elvish, for example isn't supported. So we have to be very explicit
+    # about what we're installing, or this will fail.
+    installShellCompletion --cmd ${finalAttrs.meta.mainProgram} ./comp/*.{bash,fish,zsh,nu}
+    installManPage ./man/nh.1
 
-      cargo xtask man --out-dir gen
-      installManPage gen/nh.1
-    ''
-  );
+    # Avoid populating PATH with an 'xtask' cmd
+    rm $out/bin/xtask
+  '';
 
   postFixup = ''
     wrapProgram $out/bin/nh \
       --prefix PATH : ${lib.makeBinPath runtimeDeps}
   '';
 
-  cargoHash = "sha256-cxZsePgraYevuYQSi3hTU2EsiDyn1epSIcvGi183fIU=";
+  cargoHash = "sha256-BLv69rL5L84wNTMiKHbSumFU4jVQqAiI1pS5oNLY9yE=";
 
   passthru.updateScript = nix-update-script { };
 
