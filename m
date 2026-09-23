From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] secretspec: 0.20.0 -> 0.21.0
Date: Wed, 23 Sep 2026 15:18:15 +0000
Message-ID: <566234.patch.a8fdf07c236f@nixpkgs.nixlore.dev>
In-Reply-To: <566234@nixpkgs.nixlore.dev>
References: <566234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566234/commits/a8fdf07c236f5755bc640a478e8882cd2ed168be
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/cachix/secretspec/blob/v0.21.0/CHANGELOG.md

The tests now also read IPC conformance cases and the published config
schemas from the repository, neither of which is in the crate tarball.
Fetch all fixture directories with one sparse checkout of the release
tag instead of downloading bw-shim.sh on its own.

Skip four external provider tests that validate every ancestor of the
temporary directory: in the build sandbox / is owned by the overflow uid.
Upstream fixed the tests in cachix/secretspec#455.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/se/secretspec/package.nix | 37 +++++++++++++++++++-------
 1 file changed, 27 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/se/secretspec/package.nix b/pkgs/by-name/se/secretspec/package.nix
index 31189571a4ab..2e7b9a53a760 100644
--- a/pkgs/by-name/se/secretspec/package.nix
+++ b/pkgs/by-name/se/secretspec/package.nix
@@ -2,7 +2,7 @@
   lib,
   rustPlatform,
   fetchCrate,
-  fetchurl,
+  fetchFromGitHub,
   cacert,
   gitMinimal,
   jq,
@@ -12,23 +12,31 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "secretspec";
-  version = "0.20.0";
+  version = "0.21.0";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-UuXCDQ/DiC1xDs63+kbJNC01ZQfsh2j5/qRP76MVle8=";
+    hash = "sha256-U7cSQbkOsmTfJynb1YizyZI2STpX7fz9N8JmJDHNr9w=";
   };
 
-  cargoHash = "sha256-41UxtnzpDMYpWshpopXLIXyz6rzikJkqKbvxHVua1oo=";
+  cargoHash = "sha256-rPtPWBq7MK/e9J4IHRpXlFtSwFom14QIgWXBEwJc/bI=";
 
+  # The tests read fixtures from the repository that are not part of the
+  # published crate.
   postPatch = ''
-    mkdir -p ../tests/fixtures
-    cp ${
-      fetchurl {
-        url = "https://raw.githubusercontent.com/cachix/secretspec/v${finalAttrs.version}/tests/fixtures/bw-shim.sh";
-        hash = "sha256-wHXeJk3KYu01J73BEdll9lCcjOD4+8g8rlWUw93Cyok=";
+    cp -r --no-preserve=mode ${
+      fetchFromGitHub {
+        owner = "cachix";
+        repo = "secretspec";
+        tag = "v${finalAttrs.version}";
+        sparseCheckout = [
+          "conformance/ipc/cases"
+          "docs/public/schema"
+          "tests/fixtures"
+        ];
+        hash = "sha256-nSX5ctVUuTIqgunQ8RRCJi26bS19ohj5HNedXc8rfE0=";
       }
-    } ../tests/fixtures/bw-shim.sh
+    }/{conformance,docs,tests} ..
     chmod +x ../tests/fixtures/bw-shim.sh
     patchShebangs ../tests/fixtures/bw-shim.sh
   '';
@@ -45,6 +53,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
     export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
   '';
 
+  checkFlags = [
+    # These walk every ancestor of the temporary directory and require root or
+    # user ownership; the sandbox root is owned by the overflow uid.
+    "--skip=provider::external::tests::a_sticky_world_writable_ancestor_is_accepted"
+    "--skip=provider::external::tests::a_symlinked_component_is_validated_through_to_its_target"
+    "--skip=provider::external::tests::a_writable_ancestor_above_a_tight_parent_is_rejected"
+    "--skip=provider::external::tests::platform_policy_accepts_owner_only_files_and_rejects_writable_registration"
+  ];
+
   # A test binds to localhost, which requires an explicit Darwin sandbox exception.
   __darwinAllowLocalNetworking = true;
 
