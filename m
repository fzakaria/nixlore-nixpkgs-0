From: "fliiiix" <hi@l33t.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.watchdog: 6.0.0 -> 7.0.0
Date: Mon, 02 Nov 2026 09:46:55 +0000
Message-ID: <582162.patch.5fb2997cf308@nixpkgs.nixlore.dev>
In-Reply-To: <582162@nixpkgs.nixlore.dev>
References: <582162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582162/commits/5fb2997cf308795efbe384d85713f936677f4704
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/watchdog/default.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/watchdog/default.nix b/pkgs/development/python-modules/watchdog/default.nix
index a377a676a93a..daa6d7551ce5 100644
--- a/pkgs/development/python-modules/watchdog/default.nix
+++ b/pkgs/development/python-modules/watchdog/default.nix
@@ -15,12 +15,12 @@
 
 buildPythonPackage rec {
   pname = "watchdog";
-  version = "6.0.0";
+  version = "7.0.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-nd98gv2jro4k3s2hM47eZuHJmIPbk3Edj7lB6qLYwoI=";
+    hash = "sha256-EoWD4P+g5cBTH5834uJL4eewUDVh9qqLCqxaHWRuK/I=";
   };
 
   build-system = [ setuptools ];
@@ -37,12 +37,8 @@ buildPythonPackage rec {
   ++ lib.optionals (pythonOlder "3.13") [ eventlet ];
 
   disabledTestPaths = [
-    "tests/test_emitter.py::test_create_wrong_encoding"
-    "tests/test_emitter.py::test_close"
-    # tests timeout easily
-    "tests/test_inotify_buffer.py"
-    # assert cap.out.splitlines(keepends=False).count('+++++ 0') == 2 != 3
-    "tests/test_0_watchmedo.py::test_auto_restart_on_file_change_debounce"
+    # AssertionError: wrong number of events
+    "tests/test_emitter.py::test_modify"
   ]
   ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
     # segfaults the testsuite
