From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] python3Packages.buienrader: fix setuptools 82 compat
Date: Sun, 05 Jul 2026 11:17:33 +0000
Message-ID: <538648.patch.f6ebd7fd78e3@nixpkgs.nixlore.dev>
In-Reply-To: <538648@nixpkgs.nixlore.dev>
References: <538648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538648/commits/f6ebd7fd78e3d46521613d9c0b447a41b4c6ba4a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/buienradar/default.nix     |  5 ++++
 .../buienradar/setuptools-82-compat.patch     | 30 +++++++++++++++++++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/buienradar/setuptools-82-compat.patch

diff --git a/pkgs/development/python-modules/buienradar/default.nix b/pkgs/development/python-modules/buienradar/default.nix
index 1c6bbdb29d0b..03fd6a688f7c 100644
--- a/pkgs/development/python-modules/buienradar/default.nix
+++ b/pkgs/development/python-modules/buienradar/default.nix
@@ -25,6 +25,11 @@ buildPythonPackage rec {
     hash = "sha256-DTdxzBe9fBOH5fHME++oq62xMtBKnjY7BCevwjl8VZ8=";
   };
 
+  patches = [
+    # https://github.com/mjj4791/python-buienradar/pull/26
+    ./setuptools-82-compat.patch
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
diff --git a/pkgs/development/python-modules/buienradar/setuptools-82-compat.patch b/pkgs/development/python-modules/buienradar/setuptools-82-compat.patch
new file mode 100644
index 000000000000..aff0bdafbcc2
--- /dev/null
+++ b/pkgs/development/python-modules/buienradar/setuptools-82-compat.patch
@@ -0,0 +1,30 @@
+Author: Martin Weinelt <hexa@darmstadt.ccc.de>
+Date:   Sun Jul 5 16:24:28 2026 +0200
+
+    Make compatible with setuptools 82
+    
+    This migrates the version retrieval to the stdlib importlib library.
+
+diff --git a/buienradar/__main__.py b/buienradar/__main__.py
+index b0838c1..b556374 100755
+--- a/buienradar/__main__.py
++++ b/buienradar/__main__.py
+@@ -19,8 +19,8 @@ Usage:
+ """
+ import logging
+ import sys
++from importlib.metadata import version
+ 
+-import pkg_resources
+ from docopt import docopt
+ 
+ from .buienradar import get_data, parse_data
+@@ -30,7 +30,7 @@ from .constants import CONTENT, MESSAGE, RAINCONTENT, SUCCESS
+ def main(argv=sys.argv[1:]):
+     """Parse argument and start main program."""
+     args = docopt(__doc__, argv=argv,
+-                  version=pkg_resources.require('buienradar')[0].version)
++                  version=version('buienradar'))
+ 
+     level = logging.ERROR
+     if args['-v']:
