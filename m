From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.check-manifest: fix build error with setuptools_83
Date: Mon, 14 Sep 2026 07:12:43 +0000
Message-ID: <563117.patch.c136f91b9f95@nixpkgs.nixlore.dev>
In-Reply-To: <563117@nixpkgs.nixlore.dev>
References: <563117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563117/commits/c136f91b9f95569c46d2d61f33d4a9b7914e187f
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

transitive dependency of devpi-client server which in turn uses latest setuptools

supersedes #559589
fixes #559564
---
 .../python-modules/check-manifest/default.nix | 13 +++++---
 .../setuptools-83-ignorelist.patch            | 30 +++++++++++++++++++
 2 files changed, 39 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/python-modules/check-manifest/setuptools-83-ignorelist.patch

diff --git a/pkgs/development/python-modules/check-manifest/default.nix b/pkgs/development/python-modules/check-manifest/default.nix
index 60a11b371a55..903cbfc59a9e 100644
--- a/pkgs/development/python-modules/check-manifest/default.nix
+++ b/pkgs/development/python-modules/check-manifest/default.nix
@@ -10,7 +10,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "check-manifest";
   version = "0.51";
   pyproject = true;
@@ -18,10 +18,15 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "mgedmin";
     repo = "check-manifest";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-tT6xQZwqJIsyrO9BjWweIeNgYaopziewerVBk0mFVYg=";
   };
 
+  patches = [
+    # upstream fix for setuptools >= 83, unreleased as of 0.51
+    ./setuptools-83-ignorelist.patch
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -47,9 +52,9 @@ buildPythonPackage rec {
   meta = {
     description = "Check MANIFEST.in in a Python source package for completeness";
     homepage = "https://github.com/mgedmin/check-manifest";
-    changelog = "https://github.com/mgedmin/check-manifest/blob/${version}/CHANGES.rst";
+    changelog = "https://github.com/mgedmin/check-manifest/blob/${finalAttrs.version}/CHANGES.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ lewo ];
     mainProgram = "check-manifest";
   };
-}
+})
diff --git a/pkgs/development/python-modules/check-manifest/setuptools-83-ignorelist.patch b/pkgs/development/python-modules/check-manifest/setuptools-83-ignorelist.patch
new file mode 100644
index 000000000000..2e3f2bb4a69c
--- /dev/null
+++ b/pkgs/development/python-modules/check-manifest/setuptools-83-ignorelist.patch
@@ -0,0 +1,30 @@
+Backport of upstream fix for setuptools >= 83
+
+ref:
+https://github.com/mgedmin/check-manifest/commit/5cdb776d4ad547518002ab33528b880b51378b48
+
+diff --git a/check_manifest.py b/check_manifest.py
+--- a/check_manifest.py
++++ b/check_manifest.py
+@@ -592,10 +592,19 @@ class IgnoreList:
+         self._regexps = []
+ 
+     def __repr__(self):
+-        return 'IgnoreList(%r)' % (self._regexps)
++        return 'IgnoreList(%r)' % (
++            [getattr(p, '_pattern', p) for p in self._regexps]
++        )
+ 
+     def __eq__(self, other):
+-        return isinstance(other, IgnoreList) and self._regexps == other._regexps
++        return (
++            isinstance(other, IgnoreList)
++            and len(self._regexps) == len(other._regexps)
++            and all(
++                getattr(a, '_pattern', a) == getattr(b, '_pattern', b)
++                for a, b in zip(self._regexps, other._regexps)
++            )
++        )
+ 
+     def __iadd__(self, other):
+         assert isinstance(other, IgnoreList)
