From: "Jacob Zak" <jagu.sayan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] scryer: use dev profile for checkPhase
Date: Mon, 27 Jul 2026 14:48:13 +0000
Message-ID: <546327.patch.cc7f93eadc7f@nixpkgs.nixlore.dev>
In-Reply-To: <546327@nixpkgs.nixlore.dev>
References: <546327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546327/commits/cc7f93eadc7f0667197cb9d2b55977847b8e8d31
X-GitHub-Login: jagu-sayan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also:
- disable failling tests
- add missing cacert check input
---
 pkgs/by-name/sc/scryer/package.nix | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/scryer/package.nix b/pkgs/by-name/sc/scryer/package.nix
index 4551b51a7b41..17f7bf4c93e2 100644
--- a/pkgs/by-name/sc/scryer/package.nix
+++ b/pkgs/by-name/sc/scryer/package.nix
@@ -6,6 +6,7 @@
   nodejs,
   nix-update-script,
   nasm,
+  cacert,
 }:
 let
   pname = "scryer";
@@ -42,9 +43,24 @@ rustPlatform.buildRustPackage {
 
   nativeBuildInputs = [ nasm ];
 
-  preConfigure = ''
-    export SCRYER_EMBED_UI_DIR=${webui}
-  '';
+  nativeCheckInputs = [ cacert ];
+
+  # Upstream's own CI runs its test suite on the plain `dev` profile rather
+  # than `release`, which compiles far faster and needs no LTO.
+  checkType = "debug";
+
+  checkFlags = [
+    # The embedded Sigstore TUF trust root has a hardcoded expiry date that
+    # has passed, so this fails regardless of the sandbox/environment.
+    "--skip=plugins::catalog::tests::sigstore_trust_root_rekor_keys_parse_as_der"
+    # Expects chmod/chown of a freshly created file to fully apply a setgid
+    # mask, which the build sandbox's permission model doesn't allow.
+    "--skip=workflow::file_importer::tests::enabled_permissions_apply_file_mask_and_created_folder_mask"
+    # Hardcodes /usr/bin/env, which doesn't exist on NixOS/Nix (no FHS paths).
+    "--skip=process_host::tests::execute_strips_dynamic_linker_env_and_forces_clean_path"
+  ];
+
+  env.SCRYER_EMBED_UI_DIR = webui;
 
   passthru = {
     inherit webui;
