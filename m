From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] disable test_redirect_failure_ tests for all Darwin
Date: Fri, 29 Aug 2025 19:24:23 +0000
Message-ID: <438356.patch.fb4a09b949b6@nixpkgs.nixlore.dev>
In-Reply-To: <438356@nixpkgs.nixlore.dev>
References: <438356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438356/commits/fb4a09b949b692284fa3519893e8a705a69b7ef7
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/opensearch-py/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/opensearch-py/default.nix b/pkgs/development/python-modules/opensearch-py/default.nix
index 5b33d0f02ca5..5bb1f1b43eea 100644
--- a/pkgs/development/python-modules/opensearch-py/default.nix
+++ b/pkgs/development/python-modules/opensearch-py/default.nix
@@ -91,10 +91,13 @@ buildPythonPackage rec {
     "test_sniff_on_start_waits_for_sniff_to_complete"
     "test_sniff_on_start_close_unlocks_async_calls"
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86) [
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Flaky tests: OSError: [Errno 48] Address already in use
     "test_redirect_failure_when_allow_redirect_false"
     "test_redirect_success_when_allow_redirect_true"
+
+    # Network access
+    "test_warns_if_using_non_default_ssl_kwargs_with_ssl_context"
   ];
 
   meta = {
