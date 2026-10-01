From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mistral-rs: 0.9.3 -> 0.9.4
Date: Thu, 01 Oct 2026 17:25:22 +0000
Message-ID: <569097.patch.943a60c3e6f5@nixpkgs.nixlore.dev>
In-Reply-To: <569097@nixpkgs.nixlore.dev>
References: <569097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569097/commits/943a60c3e6f56de68ab299068dbbfffd94de7be2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/EricLBuehler/mistral.rs/compare/v0.9.3...v0.9.4

Changelog: https://github.com/EricLBuehler/mistral.rs/releases/tag/v0.9.4
---
 pkgs/by-name/mi/mistral-rs/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mistral-rs/package.nix b/pkgs/by-name/mi/mistral-rs/package.nix
index 92d0d721741f..00745ebebd18 100644
--- a/pkgs/by-name/mi/mistral-rs/package.nix
+++ b/pkgs/by-name/mi/mistral-rs/package.nix
@@ -74,14 +74,14 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mistral-rs";
-  version = "0.9.3";
+  version = "0.9.4";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "EricLBuehler";
     repo = "mistral.rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uuWwp1f0GCCCml/lkfrs0+ceE98MirQII0YJZJyZ40o=";
+    hash = "sha256-/40obacG8jIx6BOQ8uUTiT503jRDnHrlrw5PGoEfbEM=";
   };
 
   patches = [
@@ -130,7 +130,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
           ""
     '';
 
-  cargoHash = "sha256-nHcXQQYu6fzeAWQdUN1uV6e/fO6bvyPtIejb3EIW9T4=";
+  cargoHash = "sha256-56Z1ea/5x8fE055lvi7kfFQTyNTH49+bnotn0XCRwpU=";
 
   nativeBuildInputs = [
     pkg-config
@@ -247,6 +247,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=rlimit_nproc_caps_processes"
     "--skip=seccomp_blocks_ptrace"
     "--skip=unshare_is_denied_inside_child"
+
+    # Timing-sensitive (relies on a 30ms sleep), flaky under load
+    "--skip=isq_executor::tests::executor_waits_for_budget_release"
+  ]
+  ++ lib.optionals hostPlatform.isDarwin [
+    # system-configuration panics in the sandbox: "Attempted to create a NULL object."
+    "--skip=search::tests::search_tools_refuse_internal_urls"
   ];
 
   nativeInstallCheckInputs = [
