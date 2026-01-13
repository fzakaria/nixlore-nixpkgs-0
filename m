From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.nox: use attrs
Date: Tue, 13 Jan 2026 23:44:45 +0000
Message-ID: <479867.patch.37ebbc1336a1@nixpkgs.nixlore.dev>
In-Reply-To: <479867@nixpkgs.nixlore.dev>
References: <479867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479867/commits/37ebbc1336a1b5d31c559d2a5a61b85642dd3663
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nox/move-to-attrs.patch | 41 +++++++++++++++++++++++++
 pkgs/by-name/no/nox/package.nix         |  8 +++--
 2 files changed, 47 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/no/nox/move-to-attrs.patch

diff --git a/pkgs/by-name/no/nox/move-to-attrs.patch b/pkgs/by-name/no/nox/move-to-attrs.patch
new file mode 100644
index 000000000000..3804f1ddc5bc
--- /dev/null
+++ b/pkgs/by-name/no/nox/move-to-attrs.patch
@@ -0,0 +1,41 @@
+diff --git a/nox/update.py b/nox/update.py
+index ea4425f..3101ab9 100644
+--- a/nox/update.py
++++ b/nox/update.py
+@@ -1,3 +1,4 @@
++import attrs
+ import click
+ import re
+ import subprocess
+@@ -6,15 +7,17 @@ from enum import Enum
+ from bisect import bisect
+ from pkg_resources import parse_version
+ from pathlib import Path
+-from characteristic import attributes
+ from collections import defaultdict
+ 
+ def query(*args):
+     return subprocess.check_output(['nix-store', '--query'] + list(args),
+                                    universal_newlines=True)
+ 
+-@attributes(['full_name', 'path'], apply_with_init=False)
++@attrs.define(init=False)
+ class NixPath:
++    full_name: str = attrs.field(default=None)
++    path: str = attrs.field(default=None)
++
+     def __init__(self, path):
+         self.path = path
+         self.is_drv = self.path.endswith('.drv')
+diff --git a/requirements.txt b/requirements.txt
+index a7bfc0e..4298b69 100644
+--- a/requirements.txt
++++ b/requirements.txt
+@@ -1,4 +1,4 @@
++attrs
+ click
+ dogpile.cache
+-characteristic
+-requests
+\ No newline at end of file
++requests
diff --git a/pkgs/by-name/no/nox/package.nix b/pkgs/by-name/no/nox/package.nix
index 80d608fd122d..51c6876415c5 100644
--- a/pkgs/by-name/no/nox/package.nix
+++ b/pkgs/by-name/no/nox/package.nix
@@ -14,7 +14,11 @@ python3Packages.buildPythonApplication rec {
     sha256 = "1qcbhdnhdhhv7q6cqdgv0q55ic8fk18526zn2yb12x9r1s0lfp9z";
   };
 
-  patches = [ ./nox-review-wip.patch ];
+  patches = [
+    ./nox-review-wip.patch
+    # https://github.com/madjar/nox/pull/100
+    ./move-to-attrs.patch
+  ];
 
   build-system = with python3Packages; [
     setuptools
@@ -25,7 +29,7 @@ python3Packages.buildPythonApplication rec {
     dogpile-cache
     click
     requests
-    characteristic
+    attrs
     setuptools # pkg_resources is imported during runtime
   ];
 
