From: =?utf-8?q?L=C6=B0=C6=A1ng_Vi=E1=BB=87t_Ho=C3=A0ng?= <tcm4095@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calc: fix usage file generation
Date: Sun, 24 May 2026 10:04:39 +0000
Message-ID: <523584.patch.f471b2d90889@nixpkgs.nixlore.dev>
In-Reply-To: <523584@nixpkgs.nixlore.dev>
References: <523584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523584/commits/f471b2d908896b2d7d162958ad150387ad8bcec0
X-GitHub-Login: player131007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - add `nroff` to generate the usage file
 - patch out `col -b` so that the escape sequences are interpreted
   properly
---
 pkgs/by-name/ca/calc/fix-usage-generation.patch | 11 +++++++++++
 pkgs/by-name/ca/calc/package.nix                |  6 ++++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/by-name/ca/calc/fix-usage-generation.patch

diff --git a/pkgs/by-name/ca/calc/fix-usage-generation.patch b/pkgs/by-name/ca/calc/fix-usage-generation.patch
new file mode 100644
index 000000000000..bd342d287001
--- /dev/null
+++ b/pkgs/by-name/ca/calc/fix-usage-generation.patch
@@ -0,0 +1,11 @@
+diff --git a/Makefile b/Makefile
+index b12766d..abc2c95 100644
+--- a/Makefile
++++ b/Makefile
+@@ -536,7 +536,7 @@ calc.usage: calc.1 ${MK_SET}
+ 	    LESSCHARSET=iso8859 ${CALCPAGER} calc.1; \
+ 	else \
+ 	    ${NROFF} -man calc.1; \
+-	fi 2>&1 | ${GREP} -E -v 'cannot adjust line' | ${COL} -b > $@
++	fi 2>&1 | ${GREP} -E -v 'cannot adjust line' > $@
+ 	${Q} echo calc.usage formed
diff --git a/pkgs/by-name/ca/calc/package.nix b/pkgs/by-name/ca/calc/package.nix
index f1448e4aed11..3052c5a5b223 100644
--- a/pkgs/by-name/ca/calc/package.nix
+++ b/pkgs/by-name/ca/calc/package.nix
@@ -6,6 +6,7 @@
   ncurses,
   readline,
   unixtools,
+  groff,
   enableReadline ? true,
 }:
 
@@ -21,6 +22,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-dPEj32SiR7RhI9fBa9ny9+EEuuiXS2WswRcDVuOMJXc=";
   };
 
+  patches = [
+    ./fix-usage-generation.patch
+  ];
+
   postPatch = ''
     substituteInPlace Makefile.target \
       --replace '-install_name ''${LIBDIR}/libcalc''${LIB_EXT_VERSION}' '-install_name ''${T}''${LIBDIR}/libcalc''${LIB_EXT_VERSION}' \
@@ -39,6 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   makeFlags = [
     "T=$(out)"
+    "NROFF=${lib.getExe' groff "nroff"}"
     "INCDIR="
     "BINDIR=/bin"
     "LIBDIR=/lib"
