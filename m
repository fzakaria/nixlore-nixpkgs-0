From: "robert jakub" <rj@project2.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caldav: fix building on darwin
Date: Sat, 04 Jul 2026 21:45:23 +0000
Message-ID: <538501.patch.7f8681c33f18@nixpkgs.nixlore.dev>
In-Reply-To: <538501@nixpkgs.nixlore.dev>
References: <538501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538501/commits/7f8681c33f1898716453b9b28a2876fa5237c121
X-GitHub-Login: robertjakub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/caldav/darwin-fix-test.patch     | 13 +++++++++++++
 pkgs/development/python-modules/caldav/default.nix  |  4 ++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/development/python-modules/caldav/darwin-fix-test.patch

diff --git a/pkgs/development/python-modules/caldav/darwin-fix-test.patch b/pkgs/development/python-modules/caldav/darwin-fix-test.patch
new file mode 100644
index 000000000000..671ca768da68
--- /dev/null
+++ b/pkgs/development/python-modules/caldav/darwin-fix-test.patch
@@ -0,0 +1,13 @@
+diff -Naur caldav-3.2.1.orig/tests/test_caldav.py caldav-3.2.1/tests/test_caldav.py
+--- caldav-3.2.1.orig/tests/test_caldav.py	2026-05-28 14:32:52.000000000 +0200
++++ caldav-3.2.1/tests/test_caldav.py	2026-07-04 22:15:51.643400969 +0200
+@@ -574,7 +574,8 @@
+     and no config file is present."""
+     from unittest.mock import patch
+ 
+-    with patch.dict(os.environ, {}, clear=True):
++    fs.create_dir("/not-exist")
++    with patch.dict(os.environ, {"HOME": "/not-exist"}, clear=True):
+         result = get_davclient()
+     assert result is None
+ 
diff --git a/pkgs/development/python-modules/caldav/default.nix b/pkgs/development/python-modules/caldav/default.nix
index 057a14eb3a5f..225907e79787 100644
--- a/pkgs/development/python-modules/caldav/default.nix
+++ b/pkgs/development/python-modules/caldav/default.nix
@@ -38,6 +38,10 @@ buildPythonPackage rec {
     hash = "sha256-SCqc0MVxKaHpES+NkDcaItHlkk0kCFj6kFqH8k08vdA=";
   };
 
+  patches = [
+    ./darwin-fix-test.patch
+  ];
+
   build-system = [
     hatchling
     hatch-vcs
