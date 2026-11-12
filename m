From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mame2015: 0-unstable-2026-04-22 -> 0-unstable-2026-09-06
Date: Thu, 12 Nov 2026 13:02:00 +0000
Message-ID: <587187.patch.3b6fcbc48ff7@nixpkgs.nixlore.dev>
In-Reply-To: <587187@nixpkgs.nixlore.dev>
References: <587187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587187/commits/3b6fcbc48ff782eb509056afc9cc1d6f4e861423
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream replaced the 'rU' open mode removed in Python 3.11 itself,
so drop our patch doing the same.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../li/libretroPackages/cores/mame2015.nix    |  7 +--
 .../cores/patches/mame2015-python311.patch    | 61 -------------------
 2 files changed, 3 insertions(+), 65 deletions(-)
 delete mode 100644 pkgs/by-name/li/libretroPackages/cores/patches/mame2015-python311.patch

diff --git a/pkgs/by-name/li/libretroPackages/cores/mame2015.nix b/pkgs/by-name/li/libretroPackages/cores/mame2015.nix
index a537e03e5633..5908e77dc348 100644
--- a/pkgs/by-name/li/libretroPackages/cores/mame2015.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/mame2015.nix
@@ -7,16 +7,15 @@
 }:
 mkLibretroCore {
   core = "mame2015";
-  version = "0-unstable-2026-04-22";
+  version = "0-unstable-2026-09-06";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "mame2015-libretro";
-    rev = "b0cd015f4de7a3979374ab70613db65415e99477";
-    hash = "sha256-EyXnHzSbLD2yAGISX8obpAUM4toVobBxM/b/Fx1F9xY=";
+    rev = "7adbf440d5f554097f58f8c6ebb673adc4320a31";
+    hash = "sha256-H11R/8JgBRISTHBxrXSiPSxY2a/P2xdbDXPwpyf6dBQ=";
   };
 
-  patches = [ ./patches/mame2015-python311.patch ];
   makeFlags = [ "PYTHON=python3" ];
   extraNativeBuildInputs = [ python3 ];
   extraBuildInputs = [ alsa-lib ];
diff --git a/pkgs/by-name/li/libretroPackages/cores/patches/mame2015-python311.patch b/pkgs/by-name/li/libretroPackages/cores/patches/mame2015-python311.patch
deleted file mode 100644
index 5827ba141506..000000000000
--- a/pkgs/by-name/li/libretroPackages/cores/patches/mame2015-python311.patch
+++ /dev/null
@@ -1,61 +0,0 @@
-diff --git a/src/emu/cpu/m6502/m6502make.py b/src/emu/cpu/m6502/m6502make.py
-index da29fc722a..3de641dd69 100755
---- a/src/emu/cpu/m6502/m6502make.py
-+++ b/src/emu/cpu/m6502/m6502make.py
-@@ -16,7 +16,7 @@ def load_opcodes(fname):
-     opcodes = []
-     logging.info("load_opcodes: %s", fname)
-     try:
--        f = open(fname, "rU")
-+        f = open(fname, "r")
-     except Exception:
-         err = sys.exc_info()[1]
-         logging.error("cannot read opcodes file %s [%s]", fname, err)
-@@ -39,7 +39,7 @@ def load_disp(fname):
-     logging.info("load_disp: %s", fname)
-     states = []
-     try:
--        f = open(fname, "rU")
-+        f = open(fname, "r")
-     except Exception:
-         err = sys.exc_info()[1]
-         logging.error("cannot read display file %s [%s]", fname, err)
-diff --git a/src/emu/cpu/m6809/m6809make.py b/src/emu/cpu/m6809/m6809make.py
-index c3d5b0f66e..79f6f90cdd 100644
---- a/src/emu/cpu/m6809/m6809make.py
-+++ b/src/emu/cpu/m6809/m6809make.py
-@@ -14,7 +14,7 @@ def load_file(fname, lines):
- 	if path != "":
- 		path += '/'
- 	try:
--		f = open(fname, "rU")
-+		f = open(fname, "r")
- 	except Exception:
- 		err = sys.exc_info()[1]
- 		sys.stderr.write("Cannot read opcodes file %s [%s]\n" % (fname, err))
-diff --git a/src/emu/cpu/mcs96/mcs96make.py b/src/emu/cpu/mcs96/mcs96make.py
-index ec5ec37a78..7ab806a653 100644
---- a/src/emu/cpu/mcs96/mcs96make.py
-+++ b/src/emu/cpu/mcs96/mcs96make.py
-@@ -71,7 +71,7 @@ def __init__(self, fname, is_196):
-         self.ea = {}
-         self.macros = {}
-         try:
--            f = open(fname, "rU")
-+            f = open(fname, "r")
-         except Exception:
-             err = sys.exc_info()[1]
-             sys.stderr.write("Cannot read opcodes file %s [%s]\n" % (fname, err))
-diff --git a/src/emu/cpu/tms57002/tmsmake.py b/src/emu/cpu/tms57002/tmsmake.py
-index 62092097d9..78f9fe43cd 100755
---- a/src/emu/cpu/tms57002/tmsmake.py
-+++ b/src/emu/cpu/tms57002/tmsmake.py
-@@ -326,7 +326,7 @@ def ins_cmp_dasm(a, b):
- def LoadLst(filename):
-     instructions = []
-     ins = None
--    for n, line in enumerate(open(filename, "rU")):
-+    for n, line in enumerate(open(filename, "r")):
-         line = line.rstrip()
-         if not line and ins:
-             # new lines separate intructions
