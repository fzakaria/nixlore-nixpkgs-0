From: "jaredmontoya" <49511278+jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wfuzz: fix build failure
Date: Wed, 12 Aug 2026 14:41:51 +0000
Message-ID: <551907.patch.bf3c63230671@nixpkgs.nixlore.dev>
In-Reply-To: <551907@nixpkgs.nixlore.dev>
References: <551907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551907/commits/bf3c63230671978f8e32c4a0787349da3de3022e
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/wfuzz/default.nix          |  4 ++-
 .../wfuzz/pkg_resources-importlib.patch       | 29 +++++++++++++++++++
 2 files changed, 32 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/wfuzz/pkg_resources-importlib.patch

diff --git a/pkgs/development/python-modules/wfuzz/default.nix b/pkgs/development/python-modules/wfuzz/default.nix
index 91cfc896c839..a888accf83cf 100644
--- a/pkgs/development/python-modules/wfuzz/default.nix
+++ b/pkgs/development/python-modules/wfuzz/default.nix
@@ -38,6 +38,9 @@ buildPythonPackage (finalAttrs: {
     # replace removed `pipes` stdlib module with `shlex` for Python >= 3.13
     # https://github.com/xmendez/wfuzz/issues/380
     ./python-313-shlex.patch
+    # replace pkg_resources with importlib.resources for Python >= 3.12
+    # https://github.com/xmendez/wfuzz/issues/381
+    ./pkg_resources-importlib.patch
   ];
 
   build-system = [ setuptools ];
@@ -49,7 +52,6 @@ buildPythonPackage (finalAttrs: {
     netaddr # src/wfuzz/plugins/payloads/{iprange,ipnet}.py
     pycurl
     pyparsing
-    setuptools
     six
   ]
   ++ lib.optionals stdenv.hostPlatform.isWindows [ colorama ];
diff --git a/pkgs/development/python-modules/wfuzz/pkg_resources-importlib.patch b/pkgs/development/python-modules/wfuzz/pkg_resources-importlib.patch
new file mode 100644
index 000000000000..cc7f00f7752d
--- /dev/null
+++ b/pkgs/development/python-modules/wfuzz/pkg_resources-importlib.patch
@@ -0,0 +1,29 @@
+Replace `pkg_resources` with `importlib.resources` for Python >= 3.12.
+
+`pkg_resources` is deprecated and is no longer shipped by setuptools >= 81,
+so importing it breaks `wfuzz.helpers.file_func` outright.
+`importlib.resources.files` is the documented stdlib replacement.
+
+Reported upstream: https://github.com/xmendez/wfuzz/issues/381
+
+diff --git a/src/wfuzz/helpers/file_func.py b/src/wfuzz/helpers/file_func.py
+--- a/src/wfuzz/helpers/file_func.py
++++ b/src/wfuzz/helpers/file_func.py
+@@ -1,7 +1,7 @@
+ import os
+ import sys
+ import re
+-import pkg_resources
++from importlib.resources import files
+
+ from chardet.universaldetector import UniversalDetector
+ import chardet
+@@ -15,7 +15,7 @@ def get_filter_help_file():
+
+     filter_help_text = None
+     try:
+-        fname = pkg_resources.resource_filename("wfuzz", FILTER_HELP_FILE)
++        fname = files("wfuzz").joinpath(FILTER_HELP_FILE)
+         filter_help_text = open(fname).read()
+     except IOError:
+         filter_help_text = open(get_path(FILTER_HELP_DEV_FILE)).read()
