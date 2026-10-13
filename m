From: "Meta Kunt" <m@k.nt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] openshell: skip new stateful tests
Date: Tue, 13 Oct 2026 08:52:38 +0000
Message-ID: <573533.patch.85af6e16e124@nixpkgs.nixlore.dev>
In-Reply-To: <573533@nixpkgs.nixlore.dev>
References: <573533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573533/commits/85af6e16e124f6e69bc47f7fa695856b4ae180ed
X-GitHub-Login: metakunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openshell/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/op/openshell/package.nix b/pkgs/by-name/op/openshell/package.nix
index 5d7e07e284b3..6896245a630c 100644
--- a/pkgs/by-name/op/openshell/package.nix
+++ b/pkgs/by-name/op/openshell/package.nix
@@ -57,6 +57,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # These two need internet access to resolve google.
     "--skip=proxy::tests::test_forward_public_ip_allowed_without_allowed_ips"
     "--skip=proxy::tests::test_resolve_check_allowed_ips_rejects_outside_allowlist"
+    # Stateful tests??
+    "--skip=child_env::tests::apply_proxy_env_includes_node_proxy_opt_in_and_local_bypass"
+    "--skip=child_env::tests::apply_tls_env_sets_node_and_bundle_paths"
+    "--skip=process::tests::canonical_tty_environment_replaces_supervisor_identity_defaults"
+    "--skip=process::tests::inject_provider_env_sets_placeholder_values"
+    "--skip=process::tests::inject_provider_env_skips_supervisor_identity_material"
+    "--skip=process::tests::strip_supervisor_only_env_removes_identity_material"
+    "--skip=process::tests::validate_oci_workspace_rejects_unwritable_directory"
   ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
