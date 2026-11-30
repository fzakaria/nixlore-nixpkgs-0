From: "Yifei Sun" <ysun@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cfspeedtest: 2.2.2 -> 2.3.0
Date: Mon, 30 Nov 2026 18:27:01 +0000
Message-ID: <595700.patch.e26cbf8bc36d@nixpkgs.nixlore.dev>
In-Reply-To: <595700@nixpkgs.nixlore.dev>
References: <595700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595700/commits/e26cbf8bc36de52b75335abd4164881bb285476f
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/code-inflation/cfspeedtest/compare/v2.2.2...v2.3.0

Changelog: https://github.com/code-inflation/cfspeedtest/releases/tag/v2.3.0
---
 pkgs/by-name/cf/cfspeedtest/package.nix | 29 +++++++++++++++----------
 1 file changed, 18 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/cf/cfspeedtest/package.nix b/pkgs/by-name/cf/cfspeedtest/package.nix
index d79ccec67afd..648d348c28bd 100644
--- a/pkgs/by-name/cf/cfspeedtest/package.nix
+++ b/pkgs/by-name/cf/cfspeedtest/package.nix
@@ -3,42 +3,49 @@
   stdenv,
   rustPlatform,
   fetchFromGitHub,
+  aws-lc,
+  cacert,
   installShellFiles,
+  pkg-config,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cfspeedtest";
-  version = "2.2.2";
+  version = "2.3.0";
+
+  __structuredAttrs = true;
+  __darwinAllowLocalNetworking = true;
 
   src = fetchFromGitHub {
     owner = "code-inflation";
     repo = "cfspeedtest";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xwiWYTqs1ZQg7CQYg2IqskMV5HMrFqNstobDkh17GyU=";
+    hash = "sha256-ut3o5vSd4kiEQ2ymFEHj3SNmHKJTpbm0Dzh9XFCeOP8=";
   };
 
-  cargoHash = "sha256-CBNShvjczlegOOrdULpPZ5GPdaWWqP3yhQFc9spaNlg=";
+  cargoHash = "sha256-Rxp0JS6Y8XqSp0dQBzK8KOgIwQm0+TbofInnU2uzpVk=";
+
+  buildInputs = [ aws-lc ];
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+  ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd cfspeedtest \
       --bash <($out/bin/cfspeedtest --generate-completion bash) \
       --fish <($out/bin/cfspeedtest --generate-completion fish) \
+      --powershell <($out/bin/cfspeedtest --generate-completion powershell) \
       --zsh <($out/bin/cfspeedtest --generate-completion zsh)
   '';
 
+  nativeCheckInputs = [ cacert ];
+
   # require internet access
   checkFlags = map (t: "--skip=${t}") [
     "speedtest::tests::test_fetch_metadata_integration"
     "speedtest::tests::test_fetch_metadata_ipv6_timeout_error"
-    "speedtest::tests::test_run_tests_does_not_retry_non_retryable_4xx"
-    "speedtest::tests::test_run_tests_retries_429_and_records_success"
-    "speedtest::tests::test_run_tests_retry_delay_resets_after_success"
-    "speedtest::tests::test_run_tests_retry_delay_uses_retry_streak_not_total_attempts"
-    "speedtest::tests::test_run_tests_stops_after_max_attempts_on_retryable_failures"
-    "speedtest::tests::test_upload_duration_excludes_delayed_response_body"
-    "speedtest::tests::test_upload_retryable_failure_parses_retry_after_without_drain_skew"
   ];
 
   meta = {
