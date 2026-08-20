From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] python3Packages.dbus-python: Re-enable tests
Date: Thu, 20 Aug 2026 16:37:36 +0000
Message-ID: <554736.patch.5418b7c27c3f@nixpkgs.nixlore.dev>
In-Reply-To: <554736@nixpkgs.nixlore.dev>
References: <554736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554736/commits/5418b7c27c3f527b7abd97cdfc76776a1939835c
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was missed in f2355396eafb598a817bd8d86e45832fde18221e.

`tests` option switched to `feature` type, which mapped the old `true` value to `auto`:
  https://gitlab.freedesktop.org/dbus/dbus-python/-/commit/37c3f5a1f62bbaddbf49f28a3122bd406395d57a

Additionally, a `pygobject3` dependency has been introduced, which causes the `auto`-enabled tests to be disabled when missing:
https://gitlab.freedesktop.org/dbus/dbus-python/-/commit/1614ee768ea45ba87d9dc7ad4db2254efe51d0fd
---
 pkgs/development/python-modules/dbus-python/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dbus-python/default.nix b/pkgs/development/python-modules/dbus-python/default.nix
index b17a32510ba5..fc648cdf7d1d 100644
--- a/pkgs/development/python-modules/dbus-python/default.nix
+++ b/pkgs/development/python-modules/dbus-python/default.nix
@@ -14,6 +14,9 @@
   # native dependencies
   dbus,
   dbus-glib,
+
+  # test dependencies
+  pygobject3,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -70,8 +73,12 @@ buildPythonPackage (finalAttrs: {
     dbus-glib
   ];
 
+  checkInputs = [
+    pygobject3
+  ];
+
   mesonFlags = [
-    (lib.mesonBool "tests" finalAttrs.finalPackage.doInstallCheck)
+    (lib.mesonEnable "tests" finalAttrs.finalPackage.doInstallCheck)
   ];
 
   # workaround bug in meson-python
