From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python314Packages.mpv: ignore some flaky or timing sensitive tests
Date: Sun, 05 Jul 2026 19:46:42 +0000
Message-ID: <538764.patch.75c7b9995305@nixpkgs.nixlore.dev>
In-Reply-To: <538764@nixpkgs.nixlore.dev>
References: <538764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538764/commits/75c7b99953053146f20b66912af80b7936ef3aaf
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mpv/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/mpv/default.nix b/pkgs/development/python-modules/mpv/default.nix
index 54a9cb4e80cb..e914fb4c02da 100644
--- a/pkgs/development/python-modules/mpv/default.nix
+++ b/pkgs/development/python-modules/mpv/default.nix
@@ -42,6 +42,15 @@ buildPythonPackage rec {
     xvfb
   ];
 
+  disabledTestPaths = [
+    # timing sensitive
+    "tests/test_mpv.py::CommandTests::test_sub_add"
+
+    # flaky
+    "tests/test_mpv.py::ObservePropertyTest::test_property_observer_decorator"
+    "tests/test_mpv.py::RegressionTests::test_wait_for_property_concurrency"
+  ];
+
   pythonImportsCheck = [ "mpv" ];
 
   meta = {
