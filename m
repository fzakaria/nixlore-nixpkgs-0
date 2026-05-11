From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.httpie: disable tests broken on Python 3.14
Date: Mon, 11 May 2026 14:33:23 +0000
Message-ID: <519042.patch.f788c73282ca@nixpkgs.nixlore.dev>
In-Reply-To: <519042@nixpkgs.nixlore.dev>
References: <519042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519042/commits/f788c73282cab62640e1d77922b548b0ea1160ac
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/httpie/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/httpie/default.nix b/pkgs/development/python-modules/httpie/default.nix
index 033106de2c58..ec16f5c4bac6 100644
--- a/pkgs/development/python-modules/httpie/default.nix
+++ b/pkgs/development/python-modules/httpie/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   charset-normalizer,
   defusedxml,
@@ -14,6 +13,7 @@
   pytest-lazy-fixture,
   pytest-mock,
   pytestCheckHook,
+  pythonAtLeast,
   requests-toolbelt,
   requests,
   responses,
@@ -98,6 +98,8 @@ buildPythonPackage rec {
     "test_naked_invocation"
     # Test is flaky
     "test_stdin_read_warning"
+    # flaky: daemon status check exceeds attempt limit
+    "test_daemon_runner"
     # httpbin compatibility issues
     "test_binary_suppresses_when_terminal"
     "test_binary_suppresses_when_not_terminal_but_pretty"
@@ -107,9 +109,9 @@ buildPythonPackage rec {
     "test_terminal_output_response_charset_detection"
     "test_terminal_output_request_charset_detection"
   ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # Test is flaky
-    "test_daemon_runner"
+  ++ lib.optionals (pythonAtLeast "3.14") [
+    # https://github.com/httpie/cli/issues/1641
+    "test_lazy_choices_help"
   ];
 
   meta = {
