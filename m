From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libretro.mame2016: 0-unstable-2022-04-06 -> 0-unstable-2026-09-06
Date: Thu, 12 Nov 2026 12:23:42 +0000
Message-ID: <587165.patch.479f96a008a1@nixpkgs.nixlore.dev>
In-Reply-To: <587165@nixpkgs.nixlore.dev>
References: <587165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587165/commits/479f96a008a12362efd73d6a6c68035fc64c1358
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream replaced the 'rU' open mode removed in Python 3.11 itself,
so drop our patch doing the same.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../li/libretroPackages/cores/mame2016.nix    |  7 +-
 .../cores/patches/mame2016-python311.patch    | 74 -------------------
 2 files changed, 3 insertions(+), 78 deletions(-)
 delete mode 100644 pkgs/by-name/li/libretroPackages/cores/patches/mame2016-python311.patch

diff --git a/pkgs/by-name/li/libretroPackages/cores/mame2016.nix b/pkgs/by-name/li/libretroPackages/cores/mame2016.nix
index d9f9cdb75c26..b236d8af43a6 100644
--- a/pkgs/by-name/li/libretroPackages/cores/mame2016.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/mame2016.nix
@@ -8,13 +8,13 @@
 }:
 mkLibretroCore {
   core = "mame2016";
-  version = "0-unstable-2022-04-06";
+  version = "0-unstable-2026-09-06";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "mame2016-libretro";
-    rev = "01058613a0109424c4e7211e49ed83ac950d3993";
-    hash = "sha256-IsM7f/zlzvomVOYlinJVqZllUhDfy4NNTeTPtNmdVak=";
+    rev = "ae07c2f88ff2482ba9f50ffc8c9e7e6fbfe97d0a";
+    hash = "sha256-Jpb7JJ4iPaNO3SuI5xZ83sh28NQShslUl1/+Q2Jd8/Y=";
   };
 
   postPatch = ''
@@ -22,7 +22,6 @@ mkLibretroCore {
     ln -s ${lib.getInclude rapidjson} 3rdparty/rapidjson
   '';
 
-  patches = [ ./patches/mame2016-python311.patch ];
   extraNativeBuildInputs = [ python3 ];
   extraBuildInputs = [ alsa-lib ];
   makeFlags = [ "PYTHON_EXECUTABLE=python3" ];
diff --git a/pkgs/by-name/li/libretroPackages/cores/patches/mame2016-python311.patch b/pkgs/by-name/li/libretroPackages/cores/patches/mame2016-python311.patch
deleted file mode 100644
index 6647e445a08d..000000000000
--- a/pkgs/by-name/li/libretroPackages/cores/patches/mame2016-python311.patch
+++ /dev/null
@@ -1,74 +0,0 @@
-diff --git a/scripts/build/verinfo.py b/scripts/build/verinfo.py
-index a73d8ad268..82a80c0984 100644
---- a/scripts/build/verinfo.py
-+++ b/scripts/build/verinfo.py
-@@ -63,7 +63,7 @@ def extract_version(input):
- build, outfmt, srcfile, dstfile = parse_args()
- 
- try:
--    fp = open(srcfile, 'rU')
-+    fp = open(srcfile, 'r')
- except IOError:
-     sys.stderr.write("Unable to open source file '%s'\n" % srcfile)
-     sys.exit(1)
-diff --git a/src/devices/cpu/m6502/m6502make.py b/src/devices/cpu/m6502/m6502make.py
-index 8bcd85f8e2..557b175966 100755
---- a/src/devices/cpu/m6502/m6502make.py
-+++ b/src/devices/cpu/m6502/m6502make.py
-@@ -18,7 +18,7 @@ def load_opcodes(fname):
-     opcodes = []
-     logging.info("load_opcodes: %s", fname)
-     try:
--        f = open(fname, "rU")
-+        f = open(fname, "r")
-     except Exception:
-         err = sys.exc_info()[1]
-         logging.error("cannot read opcodes file %s [%s]", fname, err)
-@@ -41,7 +41,7 @@ def load_disp(fname):
-     logging.info("load_disp: %s", fname)
-     states = []
-     try:
--        f = open(fname, "rU")
-+        f = open(fname, "r")
-     except Exception:
-         err = sys.exc_info()[1]
-         logging.error("cannot read display file %s [%s]", fname, err)
-diff --git a/src/devices/cpu/m6809/m6809make.py b/src/devices/cpu/m6809/m6809make.py
-index 8838b96019..e1ea25db06 100644
---- a/src/devices/cpu/m6809/m6809make.py
-+++ b/src/devices/cpu/m6809/m6809make.py
-@@ -16,7 +16,7 @@ def load_file(fname, lines):
- 	if path != "":
- 		path += '/'
- 	try:
--		f = open(fname, "rU")
-+		f = open(fname, "r")
- 	except Exception:
- 		err = sys.exc_info()[1]
- 		sys.stderr.write("Cannot read opcodes file %s [%s]\n" % (fname, err))
-diff --git a/src/devices/cpu/mcs96/mcs96make.py b/src/devices/cpu/mcs96/mcs96make.py
-index b4844942e3..207208d2b6 100644
---- a/src/devices/cpu/mcs96/mcs96make.py
-+++ b/src/devices/cpu/mcs96/mcs96make.py
-@@ -73,7 +73,7 @@ def __init__(self, fname, is_196):
-         self.ea = {}
-         self.macros = {}
-         try:
--            f = open(fname, "rU")
-+            f = open(fname, "r")
-         except Exception:
-             err = sys.exc_info()[1]
-             sys.stderr.write("Cannot read opcodes file %s [%s]\n" % (fname, err))
-diff --git a/src/devices/cpu/tms57002/tmsmake.py b/src/devices/cpu/tms57002/tmsmake.py
-index e2e12b5a4b..942ec09537 100755
---- a/src/devices/cpu/tms57002/tmsmake.py
-+++ b/src/devices/cpu/tms57002/tmsmake.py
-@@ -323,7 +323,7 @@ def AddInfo(self, line):
- def LoadLst(filename):
-     instructions = []
-     ins = None
--    for n, line in enumerate(open(filename, "rU")):
-+    for n, line in enumerate(open(filename, "r")):
-         line = line.rstrip()
-         if not line and ins:
-             # new lines separate intructions
