From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.curl-cffi: disable tests that hang and OOM
Date: Mon, 03 Nov 2025 21:05:22 +0000
Message-ID: <458241.patch.1bc6ed0dc269@nixpkgs.nixlore.dev>
In-Reply-To: <458241@nixpkgs.nixlore.dev>
References: <458241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458241/commits/1bc6ed0dc26940419b238f26fe2b24667f8169ac
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/curl-cffi/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/curl-cffi/default.nix b/pkgs/development/python-modules/curl-cffi/default.nix
index 4f5a6eec18f0..310fd84f70ad 100644
--- a/pkgs/development/python-modules/curl-cffi/default.nix
+++ b/pkgs/development/python-modules/curl-cffi/default.nix
@@ -55,6 +55,7 @@ buildPythonPackage rec {
   };
 
   patches = [ ./use-system-libs.patch ];
+
   buildInputs = [ curl-impersonate-chrome ];
 
   build-system = [
@@ -98,8 +99,11 @@ buildPythonPackage rec {
   disabledTestPaths = [
     # test accesses network
     "tests/unittest/test_smoke.py::test_async"
+    # Hangs the build (possibly forever) under websockets > 12
+    # https://github.com/lexiforest/curl_cffi/issues/657
+    "tests/unittest/test_websockets.py::test_websocket"
     # Runs out of memory while testing
-    "tests/unittest/test_websockets.py"
+    "tests/unittest/test_websockets.py::test_receive_large_messages_run_forever"
   ];
 
   disabledTests = [
@@ -121,6 +125,9 @@ buildPythonPackage rec {
     description = "Python binding for curl-impersonate via cffi";
     homepage = "https://curl-cffi.readthedocs.io";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ chuangzhu ];
+    maintainers = with lib.maintainers; [
+      chuangzhu
+      sarahec
+    ];
   };
 }
