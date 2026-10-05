From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django: fix an annoying test
Date: Mon, 05 Oct 2026 04:50:56 +0000
Message-ID: <570376.patch.fcf5061a6fba@nixpkgs.nixlore.dev>
In-Reply-To: <570376@nixpkgs.nixlore.dev>
References: <570376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570376/commits/fcf5061a6fba19aa497aa96ce86d3d8f999f6b21
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on staging-next-26.05 where this broke now.
---
 pkgs/development/python-modules/django/5.nix           |  1 +
 pkgs/development/python-modules/django/6.nix           |  1 +
 .../python-modules/django/6.x/fix-flaky-tests.patch    | 10 ++++++++++
 3 files changed, 12 insertions(+)
 create mode 100644 pkgs/development/python-modules/django/6.x/fix-flaky-tests.patch

diff --git a/pkgs/development/python-modules/django/5.nix b/pkgs/development/python-modules/django/5.nix
index 7a4f97e7334c..9411467127ff 100644
--- a/pkgs/development/python-modules/django/5.nix
+++ b/pkgs/development/python-modules/django/5.nix
@@ -61,6 +61,7 @@ buildPythonPackage (finalAttrs: {
     ./5.2/disable-failing-test.patch
     # skip flaky performnace test
     ./6.0/skip-flaky-tests.patch
+    ./6.x/fix-flaky-tests.patch
   ]
   ++ lib.optionals withGdal [
     (replaceVars ./5.2/gdal.patch {
diff --git a/pkgs/development/python-modules/django/6.nix b/pkgs/development/python-modules/django/6.nix
index 472c5d7fa3ff..164a09806553 100644
--- a/pkgs/development/python-modules/django/6.nix
+++ b/pkgs/development/python-modules/django/6.nix
@@ -65,6 +65,7 @@ buildPythonPackage (finalAttrs: {
     # https://code.djangoproject.com/ticket/36997
     # https://github.com/django/django/pull/21019
     ./6.x/invalidate-importlib-cache.patch
+    ./6.x/fix-flaky-tests.patch
   ]
   ++ lib.optionals withGdal [
     (replaceVars ./6.x/gdal.patch {
diff --git a/pkgs/development/python-modules/django/6.x/fix-flaky-tests.patch b/pkgs/development/python-modules/django/6.x/fix-flaky-tests.patch
new file mode 100644
index 000000000000..43f65b6004d9
--- /dev/null
+++ b/pkgs/development/python-modules/django/6.x/fix-flaky-tests.patch
@@ -0,0 +1,10 @@
+The "haha" string is too likely to appear e.g. in /nix/store hashes.
+--- a/tests/view_tests/tests/test_debug.py
++++ b/tests/view_tests/tests/test_debug.py
+@@ -92 +92 @@
+-            "file_data.txt": SimpleUploadedFile("file_data.txt", b"haha"),
++            "file_data.txt": SimpleUploadedFile("file_data.txt", b"hahaXGEENJAHSM"),
+@@ -97 +97 @@
+-        self.assertNotContains(response, "haha", status_code=500)
++        self.assertNotContains(response, "hahaXGEENJAHSM", status_code=500)
+
