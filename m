From: "Andrew Kvalheim" <andrew@kvalhe.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pygelf: update disabled tests
Date: Thu, 28 Aug 2025 02:28:37 +0000
Message-ID: <437753.patch.3c383ebcbb7c@nixpkgs.nixlore.dev>
In-Reply-To: <437753@nixpkgs.nixlore.dev>
References: <437753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437753/commits/3c383ebcbb7c211f29a75f8072c5d3657ecae593
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works around:

    ==================================== ERRORS ====================================
    ________________ ERROR collecting tests/test_dynamic_fields.py _________________
    tests/test_dynamic_fields.py:23: in <module>
        GelfTlsHandler(host='localhost', port=12204, validate=True, ca_certs='tests/config/cert.pem', include_extra_fields=True),
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    pygelf/handlers.py:126: in __init__
        self.ctx.load_verify_locations(cafile=ca_certs)
    E   FileNotFoundError: [Errno 2] No such file or directory
    _________________ ERROR collecting tests/test_static_fields.py _________________
    tests/test_static_fields.py:20: in <module>
        GelfTlsHandler(host='localhost', port=12204, validate=True, ca_certs='tests/config/cert.pem', **STATIC_FIELDS),
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    pygelf/handlers.py:126: in __init__
        self.ctx.load_verify_locations(cafile=ca_certs)
    E   FileNotFoundError: [Errno 2] No such file or directory
    =========================== short test summary info ============================
    ERROR tests/test_dynamic_fields.py - FileNotFoundError: [Errno 2] No such file or directory
    ERROR tests/test_static_fields.py - FileNotFoundError: [Errno 2] No such file or directory
    !!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
    ============================== 2 errors in 0.24s ===============================

Re #431074
---
 .../python-modules/pygelf/default.nix           | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pygelf/default.nix b/pkgs/development/python-modules/pygelf/default.nix
index 6b31df89924c..c4a2ef485ceb 100644
--- a/pkgs/development/python-modules/pygelf/default.nix
+++ b/pkgs/development/python-modules/pygelf/default.nix
@@ -28,17 +28,16 @@ buildPythonPackage rec {
     requests
   ];
 
-  disabledTests = [
-    # ConnectionRefusedError: [Errno 111] Connection refused
-    "test_static_fields"
-    "test_dynamic_fields"
-  ];
-
   disabledTestPaths = [
-    # These tests requires files that are stripped off by Pypi packaging
-    "tests/test_queuehandler_support.py"
-    "tests/test_debug_mode.py"
+    # The fixtures in these files fail to evaluate due to missing files `tests/config/cert.pem` and
+    # `tests/config/key.pem`. It suffices to replace them with any self-signed certificate e.g. from
+    # `nixos/tests/common/acme/server/snakeoil-certs.nix`, but after resolving that, all of the
+    # tests fail anyway with “ConnectionRefusedError: [Errno 111] Connection refused”.
     "tests/test_common_fields.py"
+    "tests/test_debug_mode.py"
+    "tests/test_dynamic_fields.py"
+    "tests/test_queuehandler_support.py"
+    "tests/test_static_fields.py"
   ];
 
   meta = {
