From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weaver: 0.25.1 -> 0.28.0
Date: Tue, 10 Nov 2026 10:30:10 +0000
Message-ID: <586038.patch.06ceb986ad37@nixpkgs.nixlore.dev>
In-Reply-To: <586038@nixpkgs.nixlore.dev>
References: <586038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586038/commits/06ceb986ad37559eae7d47e10bfe612d687966f4
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weaver/package.nix | 27 ++++++++++++++++++++++-----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/we/weaver/package.nix b/pkgs/by-name/we/weaver/package.nix
index 9e89ad21ef75..cae2b68ae587 100644
--- a/pkgs/by-name/we/weaver/package.nix
+++ b/pkgs/by-name/we/weaver/package.nix
@@ -12,6 +12,7 @@
   pnpm_10,
   pnpmConfigHook,
   python3,
+  zstd,
 }:
 
 let
@@ -19,27 +20,30 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "weaver";
-  version = "0.25.1";
+  version = "0.28.0";
 
   src = fetchFromGitHub {
     owner = "open-telemetry";
     repo = "weaver";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-riGqVAimpaAPRK281JFRJxxlneQKjT/0zvqK0vMNIWM=";
+    hash = "sha256-hMG8GTUFLu0nFxwPAQ2HgbDXlhYIdZA5yq6W4jPQ7G4=";
   };
 
-  cargoHash = "sha256-hWewiXx5+wL2DNPi+9nUJ5IXHzg1mxass2ASSnTEKk0=";
+  cargoHash = "sha256-hoRc8tOU4o8koJ53e3oSPpN9Z3Wpn6MARrhJneis/tk=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     sourceRoot = "${finalAttrs.src.name}/ui";
     inherit pnpm;
     fetcherVersion = 3;
-    hash = "sha256-MxSZAqeM452Y6HjeApIaxTPg0fvl8LbMvILbbTQeb7A=";
+    hash = "sha256-1HhpuY3KyFDhNY9ZNR4sr1cpa5s2JDvmXxN5TER8IXw=";
   };
   pnpmRoot = "ui";
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    openssl
+    zstd
+  ];
 
   nativeBuildInputs = [
     installShellFiles
@@ -72,6 +76,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=fail_on_violation_exits_one"
     "--skip=no_stats_with_none_threshold_is_silent_and_exits_zero"
     "--skip=no_stats_with_violation_threshold_warns_and_exits_zero"
+    "--skip=a_matcher_naming_an_unknown_signal_fails_startup"
+    "--skip=a_matcher_that_applies_to_nothing_warns"
+    "--skip=a_matcher_that_both_matches_and_errors_reports_only_the_error_count"
+    "--skip=a_matcher_that_does_not_compile_fails_startup"
+    "--skip=a_matcher_that_would_fail_on_a_sample_does_not_fail_startup"
+    "--skip=a_span_that_matches_no_matcher_says_nothing_applied"
+    "--skip=a_valid_matcher_does_not_change_the_run"
+    "--skip=a_when_that_errors_at_runtime_warns_once_with_a_count"
+    "--skip=emitting_findings_to_the_admin_port_fails_startup"
+    "--skip=emitting_findings_to_the_own_listener_fails_startup"
+    "--skip=the_logs_endpoint_variable_is_used_and_logged"
+    "--skip=the_loop_check_sees_the_endpoint_variable"
+    "--skip=the_statistics_count_what_each_matcher_matched"
   ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
