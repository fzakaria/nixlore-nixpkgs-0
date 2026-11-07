From: "Arne Keller" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "python3Packages.watchdog: 6.0.0 -> 7.0.0"
Date: Sat, 07 Nov 2026 22:12:22 +0000
Message-ID: <584717.patch.39943a369945@nixpkgs.nixlore.dev>
In-Reply-To: <584717@nixpkgs.nixlore.dev>
References: <584717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584717/commits/39943a3699450b63a40a14ae6e231b31d715c8eb
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/watchdog/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/watchdog/default.nix b/pkgs/development/python-modules/watchdog/default.nix
index daa6d7551ce5..a377a676a93a 100644
--- a/pkgs/development/python-modules/watchdog/default.nix
+++ b/pkgs/development/python-modules/watchdog/default.nix
@@ -15,12 +15,12 @@
 
 buildPythonPackage rec {
   pname = "watchdog";
-  version = "7.0.0";
+  version = "6.0.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-EoWD4P+g5cBTH5834uJL4eewUDVh9qqLCqxaHWRuK/I=";
+    hash = "sha256-nd98gv2jro4k3s2hM47eZuHJmIPbk3Edj7lB6qLYwoI=";
   };
 
   build-system = [ setuptools ];
@@ -37,8 +37,12 @@ buildPythonPackage rec {
   ++ lib.optionals (pythonOlder "3.13") [ eventlet ];
 
   disabledTestPaths = [
-    # AssertionError: wrong number of events
-    "tests/test_emitter.py::test_modify"
+    "tests/test_emitter.py::test_create_wrong_encoding"
+    "tests/test_emitter.py::test_close"
+    # tests timeout easily
+    "tests/test_inotify_buffer.py"
+    # assert cap.out.splitlines(keepends=False).count('+++++ 0') == 2 != 3
+    "tests/test_0_watchmedo.py::test_auto_restart_on_file_change_debounce"
   ]
   ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
     # segfaults the testsuite
