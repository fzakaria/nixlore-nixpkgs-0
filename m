From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python3Packages.wandb: adapt 0.29.0 to release-26.05
Date: Wed, 16 Sep 2026 21:41:54 +0000
Message-ID: <564033.patch.0a9f20812eee@nixpkgs.nixlore.dev>
In-Reply-To: <564033@nixpkgs.nixlore.dev>
References: <564033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564033/commits/0a9f20812eee7411bc0002528267bca58fd9373e
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep release-26.05's OpenTelemetry API 1.34.0 and relax wandb's declared
1.43.0 lower bound. The SDK only imports SeverityNumber from that package,
and the full Python 3.13 and 3.14 test suites pass with the stable version,
so a global OpenTelemetry update would add rebuild risk without a demonstrated
compatibility need.

Exclude tests for wandb's optional sandbox extra because they require
cwsandbox 1.x while the release carries 0.23.0. Do not backport the unrelated
cwsandbox or spaCy commits from the original 0.29.0 PR; ordinary wandb runtime
behavior and its security fix remain covered.

Not-cherry-picked-because: Stable-only dependency compatibility adaptation; master already carries newer dependency versions.
Assisted-by: OpenAI Codex (gpt-5.6-sol)
---
 pkgs/development/python-modules/wandb/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
index 90ad064083d8..c1a763cb124d 100644
--- a/pkgs/development/python-modules/wandb/default.nix
+++ b/pkgs/development/python-modules/wandb/default.nix
@@ -251,6 +251,9 @@ buildPythonPackage (finalAttrs: {
     xxhash
   ];
 
+  # wandb only imports SeverityNumber, which is available in release-26.05's 1.34.0.
+  pythonRelaxDeps = [ "opentelemetry-api" ];
+
   __darwinAllowLocalNetworking = true;
 
   nativeCheckInputs = [
@@ -308,6 +311,9 @@ buildPythonPackage (finalAttrs: {
     # Require docker access
     "tests/system_tests"
 
+    # The optional sandbox extra requires cwsandbox >= 1.0, but release-26.05 has 0.23.
+    "tests/unit_tests/test_sandbox"
+
     # broke somewhere between sentry-sdk 2.15.0 and 2.22.0
     "tests/unit_tests/test_analytics/test_sentry.py"
 
