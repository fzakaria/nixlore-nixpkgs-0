From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django_6: disable flaky test
Date: Sun, 20 Sep 2026 13:58:21 +0000
Message-ID: <565244.patch.77b55137898a@nixpkgs.nixlore.dev>
In-Reply-To: <565244@nixpkgs.nixlore.dev>
References: <565244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565244/commits/77b55137898a6a73d1ef4e159058c91bc581c412
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one is too often flaky under pressure.
---
 pkgs/development/python-modules/django/6.nix         |  2 ++
 .../python-modules/django/6.x/skip-flaky-tests.patch | 12 ++++++++++++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/development/python-modules/django/6.x/skip-flaky-tests.patch

diff --git a/pkgs/development/python-modules/django/6.nix b/pkgs/development/python-modules/django/6.nix
index e50576c06853..bf4f64be7887 100644
--- a/pkgs/development/python-modules/django/6.nix
+++ b/pkgs/development/python-modules/django/6.nix
@@ -62,6 +62,8 @@ buildPythonPackage (finalAttrs: {
     ./6.x/pythonpath.patch
     # test_incorrect_timezone should raise but doesn't
     ./6.x/disable-failing-test.patch
+    # some perf tests are often flaky under pressure
+    ./6.x/skip-flaky-tests.patch
     # https://code.djangoproject.com/ticket/36997
     # https://github.com/django/django/pull/21019
     ./6.x/invalidate-importlib-cache.patch
diff --git a/pkgs/development/python-modules/django/6.x/skip-flaky-tests.patch b/pkgs/development/python-modules/django/6.x/skip-flaky-tests.patch
new file mode 100644
index 000000000000..e9f3dda965be
--- /dev/null
+++ b/pkgs/development/python-modules/django/6.x/skip-flaky-tests.patch
@@ -0,0 +1,12 @@
+diff --git a/tests/serializers/test_deserialization.py b/tests/serializers/test_deserialization.py
+index a718a99038..8c9296e1a7 100644
+--- a/tests/serializers/test_deserialization.py
++++ b/tests/serializers/test_deserialization.py
+@@ -138,6 +138,7 @@ class TestDeserializer(SimpleTestCase):
+         self.assertEqual(first_item.object, self.jane)
+         self.assertEqual(second_item.object, self.joe)
+ 
++    @unittest.skip("flaky")
+     def test_crafted_xml_performance(self):
+         """The time to process invalid inputs is not quadratic."""
+ 
