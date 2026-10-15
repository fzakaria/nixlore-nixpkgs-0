From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zizmor: 1.30.1 -> 1.31.0
Date: Thu, 15 Oct 2026 16:14:33 +0000
Message-ID: <574519.patch.a2c45b65a236@nixpkgs.nixlore.dev>
In-Reply-To: <574519@nixpkgs.nixlore.dev>
References: <574519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574519/commits/a2c45b65a2369a7a5902bbdb13c62c20d7a44397
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 293442244f42bdbcace6d80cb53fd484713758e5)
---
 pkgs/by-name/zi/zizmor/package.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/zi/zizmor/package.nix b/pkgs/by-name/zi/zizmor/package.nix
index 66c35148d4bb..70be96100cf4 100644
--- a/pkgs/by-name/zi/zizmor/package.nix
+++ b/pkgs/by-name/zi/zizmor/package.nix
@@ -11,16 +11,16 @@
 
 rustPackages_1_97.rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zizmor";
-  version = "1.30.1";
+  version = "1.31.0";
 
   src = fetchFromGitHub {
     owner = "zizmorcore";
     repo = "zizmor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Oay7x5bS85w7bszaUHRyh/PuMA1d4hd7l//HqsV8Z3A=";
+    hash = "sha256-4+0Pr1KgRSPV+pGiLQi8SrrWFAnSp6BpAGahnnMYdXg=";
   };
 
-  cargoHash = "sha256-0cDYV7e9S6r4xF4UTqH3DAKGmwOkJ/DrOJd8Ohr9LwM=";
+  cargoHash = "sha256-Tdi0XyQgyL2823OOYqBxSBL00o1iIidmTV8+q+cFI9w=";
 
   buildInputs = [
     rust-jemalloc-sys
@@ -31,14 +31,6 @@ rustPackages_1_97.rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   checkFlags = [
-    # need network
-    "--skip=audit::known_vulnerable_actions::tests::test_first_patched_version_priority"
-    "--skip=audit::known_vulnerable_actions::tests::test_fix_symbolic_ref"
-    "--skip=audit::known_vulnerable_actions::tests::test_fix_upgrade_action_with_subpath"
-    "--skip=audit::known_vulnerable_actions::tests::test_fix_upgrade_actions_checkout"
-    "--skip=audit::known_vulnerable_actions::tests::test_fix_upgrade_actions_setup_node"
-    "--skip=audit::known_vulnerable_actions::tests::test_fix_upgrade_multiple_vulnerable_actions"
-    "--skip=audit::known_vulnerable_actions::tests::test_fix_upgrade_third_party_action"
     # insta snapshot appears to depend on checkout structure
     "--skip=e2e::issue_1745"
   ];
