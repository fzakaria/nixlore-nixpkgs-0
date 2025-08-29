From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.opensearch-py: disable failing async tests
Date: Fri, 29 Aug 2025 19:24:22 +0000
Message-ID: <438356.patch.f8ec6da6950b@nixpkgs.nixlore.dev>
In-Reply-To: <438356@nixpkgs.nixlore.dev>
References: <438356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438356/commits/f8ec6da6950bba636ca237179ea9b3aa5e2fefa0
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/opensearch-project/opensearch-py/issues/949
---
 pkgs/development/python-modules/opensearch-py/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/opensearch-py/default.nix b/pkgs/development/python-modules/opensearch-py/default.nix
index ec066248dde8..5b33d0f02ca5 100644
--- a/pkgs/development/python-modules/opensearch-py/default.nix
+++ b/pkgs/development/python-modules/opensearch-py/default.nix
@@ -54,6 +54,7 @@ buildPythonPackage rec {
   optional-dependencies.async = [ aiohttp ];
 
   nativeCheckInputs = [
+    aiohttp
     botocore
     mock
     pytest-asyncio
@@ -82,6 +83,13 @@ buildPythonPackage rec {
     # Failing tests, issue opened at https://github.com/opensearch-project/opensearch-py/issues/849
     "test_basicauth_in_request_session"
     "test_callable_in_request_session"
+
+    # Failing tests, issue opened at https://github.com/opensearch-project/opensearch-py/issues/949
+    # fixture 'event_loop' not found
+    "test_sniff_after_n_seconds"
+    "test_sniff_on_start_error_if_no_sniffed_hosts"
+    "test_sniff_on_start_waits_for_sniff_to_complete"
+    "test_sniff_on_start_close_unlocks_async_calls"
   ]
   ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86) [
     # Flaky tests: OSError: [Errno 48] Address already in use
