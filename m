From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] secretspec: 0.21.1 -> 0.22.0
Date: Wed, 09 Dec 2026 11:05:29 +0000
Message-ID: <599783.patch.a97439def5cb@nixpkgs.nixlore.dev>
In-Reply-To: <599783@nixpkgs.nixlore.dev>
References: <599783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599783/commits/a97439def5cb18e1ee75f1c6b39bffcdd334ccae
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209110529.5AxdP2yAEVd4PhYWWaIwsM7wTZEL1d8N6dj0kXWtVUo@z>

https://github.com/cachix/secretspec/releases/tag/v0.22.0

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/se/secretspec/package.nix | 45 ++++++++++++++++++++++++--
 1 file changed, 42 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/secretspec/package.nix b/pkgs/by-name/se/secretspec/package.nix
index cd46e39add27..9511a176977d 100644
--- a/pkgs/by-name/se/secretspec/package.nix
+++ b/pkgs/by-name/se/secretspec/package.nix
@@ -1,29 +1,52 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchCrate,
+  fetchpatch2,
+  aws-lc,
   cacert,
   gitMinimal,
   jq,
+  nasm,
+  pkg-config,
   sops,
   nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "secretspec";
-  version = "0.21.1";
+  version = "0.22.0";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-VCvo+O3IHVUeZG6cxBmWy8/CEDZOwVr8IVcWxroUd00=";
+    hash = "sha256-SoqZ53c31tHodUPxdZHlXirCElRBe2brrbjH4/aWkaE=";
   };
 
-  cargoHash = "sha256-cA7HmOxCrfPiBKI8xxxpRBvGLUgyl4Ts1uhoCt0bBuk=";
+  cargoHash = "sha256-bUdk7mNGyjODIHNJn3fmxYZlNVU+O+/Xj7WtBQovhPI=";
+
+  patches = [
+    (fetchpatch2 {
+      name = "fix-sigpipe-on-child-exit.patch";
+      url = "https://github.com/cachix/secretspec/commit/a1da5201cc326d2b7238a43570f3351ed21b8822.patch?full_index=1";
+      relative = "secretspec";
+      hash = "sha256-bxg4czIewRCUm4OK7kwbjfnYehIY+1/GzmJQH4KjxAo=";
+    })
+  ];
 
   postPatch = ''
     patchShebangs tests/fixtures/bw-shim.sh
   '';
 
+  # Windows builds AWS-LC from the crate's bundled source.
+  nativeBuildInputs = if stdenv.hostPlatform.isWindows then [ nasm ] else [ pkg-config ];
+
+  buildInputs = lib.optionals (!stdenv.hostPlatform.isWindows) [ aws-lc ];
+
+  ${if stdenv.hostPlatform.isWindows then "preBuild" else null} = ''
+    export AWS_LC_SYS_USE_SYSTEM=0
+  '';
+
   nativeCheckInputs = [
     gitMinimal
     jq
@@ -34,8 +57,24 @@ rustPlatform.buildRustPackage (finalAttrs: {
     export HOME="$TMPDIR"
     export NO_COLOR=1
     export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
+    # File lease tests need the CLI on release builds.
+    export SECRETSPEC_BIN="$PWD/$releaseDir/secretspec"
   '';
 
+  # These tests mount RAM disks with hdiutil, which the Darwin sandbox prevents.
+  ${if stdenv.hostPlatform.isDarwin then "checkFlags" else null} = [
+    "--skip=secrets::output_redaction_tests::run_handoff_preserves_existing_owned_results"
+    "--skip=installed_cli_hosts_a_lease_without_an_application_helper_hook"
+    "--skip=published_lease_adapter_preserves_suffixes_and_io_errors"
+    "--skip=installed_cli_works_with_closed_standard_descriptors"
+    "--skip=validated_and_cloned_values_retain_the_lease"
+    "--skip=native_release_revokes_hidden_dependencies_and_is_idempotent"
+    "--skip=separate_results_share_storage_but_release_independently"
+    "--skip=native_reader_requires_a_live_result_and_its_exact_path"
+    "--skip=changing_storage_preserves_existing_results"
+    "--skip=leased_typed_files_keep_their_extension"
+  ];
+
   # A test binds to localhost, which requires an explicit Darwin sandbox exception.
   __darwinAllowLocalNetworking = true;
 
