From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 80/83] python3Packages.mpv: ignore some flaky or timing sensitive tests
Date: Sun, 02 Aug 2026 06:08:28 +0000
Message-ID: <548333.patch.b1fc5cdda2d3@nixpkgs.nixlore.dev>
In-Reply-To: <548333@nixpkgs.nixlore.dev>
References: <548333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548333/commits/b1fc5cdda2d3129ab033523cfff20186cb699380
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 75c7b99953053146f20b66912af80b7936ef3aaf)
https://hydra.nixos.org/build/340879146/step/3/log/tail
---
 pkgs/development/python-modules/mpv/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/mpv/default.nix b/pkgs/development/python-modules/mpv/default.nix
index 892f0726382c..3ae1b200cbc0 100644
--- a/pkgs/development/python-modules/mpv/default.nix
+++ b/pkgs/development/python-modules/mpv/default.nix
@@ -40,6 +40,15 @@ buildPythonPackage rec {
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
