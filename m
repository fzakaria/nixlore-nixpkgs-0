From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/32] python3Packages.curl-cffi: fix Hydra test/timeout failures
Date: Sat, 01 Nov 2025 17:42:58 +0000
Message-ID: <457592.patch.f8e5a06911ed@nixpkgs.nixlore.dev>
In-Reply-To: <457592@nixpkgs.nixlore.dev>
References: <457592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457592/commits/f8e5a06911edacf3356790870d64dda43b64f96d
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two issues: race in `test_websockets` and
`test_receive_large_messages_run_forever` hanging.
---
 .../python-modules/curl-cffi/default.nix      | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/curl-cffi/default.nix b/pkgs/development/python-modules/curl-cffi/default.nix
index ac1eb455aa11..de8531df2a8d 100644
--- a/pkgs/development/python-modules/curl-cffi/default.nix
+++ b/pkgs/development/python-modules/curl-cffi/default.nix
@@ -1,5 +1,4 @@
 {
-  stdenv,
   lib,
   buildPythonPackage,
   fetchFromGitHub,
@@ -35,7 +34,10 @@ buildPythonPackage rec {
     hash = "sha256-JXfqZTf26kl2P0OMAw/aTdjQaGtdyTpNnhRPlwMiZNw=";
   };
 
-  patches = [ ./use-system-libs.patch ];
+  patches = [
+    ./use-system-libs.patch
+  ];
+
   buildInputs = [ curl-impersonate-chrome ];
 
   build-system = [
@@ -76,13 +78,6 @@ buildPythonPackage rec {
     "tests/unittest"
   ];
 
-  disabledTestPaths = [
-    # test accesses network
-    "tests/unittest/test_smoke.py::test_async"
-    # Runs out of memory while testing
-    "tests/unittest/test_websockets.py"
-  ];
-
   disabledTests = [
     # FIXME ImpersonateError: Impersonating chrome136 is not supported
     "test_impersonate_without_version"
@@ -91,8 +86,14 @@ buildPythonPackage rec {
     "test_update_params"
     # tests access network
     "test_add_handle"
+    "test_async"
     "test_socket_action"
     "test_without_impersonate"
+    # Hangs the build (possibly forever)
+    # https://github.com/lexiforest/curl_cffi/issues/657
+    "test_websocket"
+    # Runs out of memory
+    "test_receive_large_messages_run_forever"
   ];
 
   __darwinAllowLocalNetworking = true;
