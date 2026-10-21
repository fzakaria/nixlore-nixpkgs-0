From: "Jamer Rebolledo" <jamerrq@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bumblebee-status: fix build with setuptools 82
Date: Wed, 21 Oct 2026 17:33:47 +0000
Message-ID: <576929.patch.0577d812e798@nixpkgs.nixlore.dev>
In-Reply-To: <576929@nixpkgs.nixlore.dev>
References: <576929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576929/commits/0577d812e798c1fef99c6eb1e6cee6680ed88ff9
X-GitHub-Login: jamerrq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setuptools 82 removed pkg_resources, which the zpool module imported for
parse_version. Patch it to use packaging.version.Version instead, which
pkg_resources.parse_version has been an alias of since setuptools 66.

With the tests passing again, pythonMetadataCheckPhase failed as well:
versioneer derives the version from git, so the wheel was built as
0+unknown. Pin the version in setup.py.

Assisted-by: OpenCode (Claude Opus 5, 1M context)
---
 pkgs/by-name/bu/bumblebee-status/package.nix  |  8 +++++
 pkgs/by-name/bu/bumblebee-status/plugins.nix  |  2 +-
 ...replace-pkg-resources-with-packaging.patch | 34 +++++++++++++++++++
 3 files changed, 43 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/bu/bumblebee-status/replace-pkg-resources-with-packaging.patch

diff --git a/pkgs/by-name/bu/bumblebee-status/package.nix b/pkgs/by-name/bu/bumblebee-status/package.nix
index 79d4dd9d0882..2456e9498a72 100644
--- a/pkgs/by-name/bu/bumblebee-status/package.nix
+++ b/pkgs/by-name/bu/bumblebee-status/package.nix
@@ -38,8 +38,15 @@ python3.pkgs.buildPythonPackage {
       url = "https://github.com/tobi-wan-kenobi/bumblebee-status/commit/2fe8f1ff1444daf155b18318005f33a76a5d64b4.patch";
       hash = "sha256-BC1cgQDMJkhuEgq8NJ28521CHbEfqIMueHkFXXlZz2w=";
     })
+    # pkg_resources was removed in setuptools 82
+    ./replace-pkg-resources-with-packaging.patch
   ];
 
+  # versioneer derives the version from git, which is unavailable in the source
+  postPatch = ''
+    substituteInPlace setup.py --replace-fail "versioneer.get_version()" "'${version}'"
+  '';
+
   build-system = with python3.pkgs; [
     setuptools
   ];
@@ -51,6 +58,7 @@ python3.pkgs.buildPythonPackage {
   nativeCheckInputs = with python3.pkgs; [
     freezegun
     netifaces
+    packaging
     psutil
     pytest
     pytest-mock
diff --git a/pkgs/by-name/bu/bumblebee-status/plugins.nix b/pkgs/by-name/bu/bumblebee-status/plugins.nix
index 62af4f8cd933..4d7f6acfa74f 100644
--- a/pkgs/by-name/bu/bumblebee-status/plugins.nix
+++ b/pkgs/by-name/bu/bumblebee-status/plugins.nix
@@ -207,5 +207,5 @@ in
   # i3 is optional
   xrandr.propagatedBuildInputs = [ pkgs.xrandr ];
   yubikey.propagatedBuildInputs = [ pkgs.yubico ];
-  zpool = { };
+  zpool.propagatedBuildInputs = [ py.packaging ];
 }
diff --git a/pkgs/by-name/bu/bumblebee-status/replace-pkg-resources-with-packaging.patch b/pkgs/by-name/bu/bumblebee-status/replace-pkg-resources-with-packaging.patch
new file mode 100644
index 000000000000..ac78d1c3cd29
--- /dev/null
+++ b/pkgs/by-name/bu/bumblebee-status/replace-pkg-resources-with-packaging.patch
@@ -0,0 +1,34 @@
+diff --git a/bumblebee_status/modules/contrib/zpool.py b/bumblebee_status/modules/contrib/zpool.py
+index 9863793..f791dff 100644
+--- a/bumblebee_status/modules/contrib/zpool.py
++++ b/bumblebee_status/modules/contrib/zpool.py
+@@ -31,7 +31,7 @@ contributed by `adam-dej <https://github.com/adam-dej>`_ - many thanks!
+ 
+ import time
+ import logging
+-from pkg_resources import parse_version
++from packaging.version import Version
+ 
+ log = logging.getLogger(__name__)
+ 
+@@ -82,7 +82,7 @@ class Module(core.module.Module):
+         for raw_zpool in raw_zpools:
+             try:
+                 # Ignored fields (assigned to _) are 'expandsz' and 'altroot', also 'ckpoint' in ZFS 0.8.0+
+-                if parse_version(zfs_version) < parse_version("0.8.0"):
++                if Version(zfs_version) < Version("0.8.0"):
+                     (
+                         name,
+                         size,
+diff --git a/tests/modules/contrib/test_zpool.py b/tests/modules/contrib/test_zpool.py
+index 5577e00..8c0521e 100644
+--- a/tests/modules/contrib/test_zpool.py
++++ b/tests/modules/contrib/test_zpool.py
+@@ -1,6 +1,6 @@
+ import pytest
+ 
+-pytest.importorskip("pkg_resources")
++pytest.importorskip("packaging")
+ 
+ def test_load_module():
+     __import__("modules.contrib.zpool")
