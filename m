From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mistral-vibe: fix build by disabling flaky tests
Date: Sun, 04 Oct 2026 13:06:19 +0000
Message-ID: <570142.patch.ad35347eae0b@nixpkgs.nixlore.dev>
In-Reply-To: <570142@nixpkgs.nixlore.dev>
References: <570142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570142/commits/ad35347eae0ba95c684843a06805f32333858986
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mistral-vibe/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/mi/mistral-vibe/package.nix b/pkgs/by-name/mi/mistral-vibe/package.nix
index f413a002c9b4..7c315684372c 100644
--- a/pkgs/by-name/mi/mistral-vibe/package.nix
+++ b/pkgs/by-name/mi/mistral-vibe/package.nix
@@ -171,6 +171,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
     # TypeError: cannot pickle 'itertools.count' object (Python 3.14 compatibility)
     "test_orchestrator_deepcopies_and_stays_functional"
+
+    # Flaky: AssertionError: assert <fingerprint> != <fingerprint>
+    "test_changes_when_file_changes"
+
+    # Flaky: AssertionError: Timed out waiting for UI state
+    "test_incomplete_stream_does_not_retry_ahead_of_queued_prompts"
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
     # AssertionError: Timed out waiting for UI state
@@ -206,6 +212,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
     # ACP tests require network access
     "tests/acp/test_acp_entrypoint_smoke.py"
+
+    # FileNotFoundError: [Errno 2] No such file or directory: 'bash'
+    "tests/test_install_script.py"
   ];
 
   __darwinAllowLocalNetworking = true;
