From: "kawayww" <kawayww@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tola: enable tests
Date: Wed, 21 Oct 2026 06:58:59 +0000
Message-ID: <576712.patch.5641be1e9fd8@nixpkgs.nixlore.dev>
In-Reply-To: <576712@nixpkgs.nixlore.dev>
References: <576712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576712/commits/5641be1e9fd8835b45e972795c3640c6fae60d56
X-GitHub-Login: kawayww
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tola/package.nix | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/tola/package.nix b/pkgs/by-name/to/tola/package.nix
index 7071180d09ab..afb64af73b24 100644
--- a/pkgs/by-name/to/tola/package.nix
+++ b/pkgs/by-name/to/tola/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitHub,
   cmake,
@@ -30,8 +31,22 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-0cpAm4QHvgH0VlZm65/5pmD82nTBl23kHkNouiyXFyE=";
 
-  # There are not any tests in source project.
-  doCheck = false;
+  # Tests bind localhost TCP listeners on macOS.
+  __darwinAllowLocalNetworking = true;
+
+  # TODO: drop this list once upstream feature-gates these tests.
+  # FSEvents is unavailable in the Darwin sandbox.
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    "--skip=dev::rebuild::tests::failed_font_reads_remain_watched"
+    "--skip=dev::rebuild::tests::rejected_config_frees_generator_events"
+    "--skip=dev::watch::fs::tests::failed_candidate_keeps_hook_inputs"
+    "--skip=dev::watch::fs::tests::failed_chain_retry_follows_recorded_hook_output"
+    "--skip=dev::watch::fs::tests::failed_hook_outputs_never_suppress"
+    "--skip=dev::watch::fs::tests::missing_candidate_inputs_wake_recovery"
+    "--skip=dev::watch::fs::tests::repaired_package_input_rechecks_once"
+  ];
+
+  cargoTestFlags = [ "--workspace" ];
 
   meta = {
     description = "Typst-based static site generator";
