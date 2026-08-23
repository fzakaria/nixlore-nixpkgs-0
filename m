From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] python3Packages.anyio: Fetch patch for test_keyboard_interrupt_does_not_resume_test timeout
Date: Sun, 23 Aug 2026 23:50:51 +0000
Message-ID: <555900.patch.27f0b4544fdd@nixpkgs.nixlore.dev>
In-Reply-To: <555900@nixpkgs.nixlore.dev>
References: <555900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555900/commits/27f0b4544fdd06b26cdd30885d21611fafaa11ce
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/anyio/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/anyio/default.nix b/pkgs/development/python-modules/anyio/default.nix
index 616b07091526..0fde9aa4637a 100644
--- a/pkgs/development/python-modules/anyio/default.nix
+++ b/pkgs/development/python-modules/anyio/default.nix
@@ -3,6 +3,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   pythonOlder,
 
   # build-system
@@ -42,6 +43,14 @@ buildPythonPackage rec {
     hash = "sha256-MEU0c8/NI1vlyNtBsg/hGLv6DR619ZqoZzNY1eJLEWM=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "0001-anyio-Fixed-timeout-in-test_keyboard_interrupt_does_not_resume_test.patch";
+      url = "https://github.com/agronholm/anyio/commit/61af6c65c4f047fe5f2d71ca0d4983537a18950c.patch";
+      hash = "sha256-xSyoq7B4u9ygc/fZGDyF5uHhZud8IQ84Yb+/C1oL8WM=";
+    })
+  ];
+
   build-system = [ setuptools-scm ];
 
   dependencies = [
@@ -92,8 +101,6 @@ buildPythonPackage rec {
     #  3 second timeout expired
     "test_keyboardinterrupt_during_test"
     "test_dynamic_async_fixture_access_does_not_hang"
-    # 5 second timeout expires on weak hardware
-    "test_keyboard_interrupt_does_not_resume_test"
     # racy with high thread count, see https://github.com/NixOS/nixpkgs/issues/448125
     "test_multiple_threads"
 
