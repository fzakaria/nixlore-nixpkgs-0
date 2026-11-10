From: "Saurabh" <jhanjeesaurabh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jactionlint: 2.4.0 -> 2.5.0
Date: Tue, 10 Nov 2026 07:47:11 +0000
Message-ID: <585974.patch.fc3d3ed9682c@nixpkgs.nixlore.dev>
In-Reply-To: <585974@nixpkgs.nixlore.dev>
References: <585974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585974/commits/fc3d3ed9682cf80a15160a6590bb7c714bc81cd0
X-GitHub-Login: Shrub24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jdx/jactionlint/blob/v2.5.0/CHANGELOG.md

Fixes the check phase of 2.4.0, which fails since 2026-11-02: its golden test files list macos-14 as a runner label, but GitHub retired it that day and the linter reports retired labels based on the current date. 2.5.0 regenerates them.

The two golden files that list ubuntu-22.04 break the same way when it retires on 2027-04-17, so skip them. Also skip TestOwnWorkflowsPlanAndDryRun, new in 2.5.0, which downloads a workflow from codeload.github.com like the other tests that need network access.

Assisted-by: Pi-Bolt (OpenAI gpt-6.1-sol)
---
 pkgs/by-name/ja/jactionlint/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ja/jactionlint/package.nix b/pkgs/by-name/ja/jactionlint/package.nix
index 4b1a789ceb40..c596d19e2dab 100644
--- a/pkgs/by-name/ja/jactionlint/package.nix
+++ b/pkgs/by-name/ja/jactionlint/package.nix
@@ -11,14 +11,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "jactionlint";
-  version = "2.4.0";
+  version = "2.5.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jdx";
     repo = "jactionlint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-biLyemR356UmjpE8ckN922WgF7WxByrfVs79Y8KQTTw=";
+    hash = "sha256-u9qyLHqiccAzLKOS8MPA0Nq/CWLu2GGYConX5xUFXks=";
   };
 
   vendorHash = "sha256-jf7hKPnaSl4iTYT0mtRRAEmgLKAA/lj0vSVoO9+iOvw=";
@@ -58,6 +58,9 @@ buildGoModule (finalAttrs: {
         "TestLinterFormatErrorMessageInSARIF"
         "TestNoFixGoldens"
         "TestOnlineCoverageGoldens"
+        # Golden files list ubuntu-22.04, which GitHub retires on 2027-04-17, and the linter reads the current date
+        "TestLinterLintError/err/runner_label_concatenation"
+        "TestLinterLintError/err/runner_labels_latest_conflict"
         # Needs real internet access, which the build sandbox does not provide
         "TestFetchError/not_found"
         "TestFetchRemoteYAML"
@@ -66,6 +69,7 @@ buildGoModule (finalAttrs: {
         "TestDetectNoRelease/no_new_version.json"
         "TestCouldNotFetch"
         "TestFetchURL"
+        "TestOwnWorkflowsPlanAndDryRun"
       ];
     in
     [ "-skip=^${lib.concatStringsSep "$|^" skippedTests}$" ];
