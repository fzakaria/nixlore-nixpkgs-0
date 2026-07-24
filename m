From: "Mohamed Gaber" <me@donn.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] judy: replace struct hack with flexible array + enable tests
Date: Fri, 24 Jul 2026 06:09:45 +0000
Message-ID: <545141.patch.21ff12ee0782@nixpkgs.nixlore.dev>
In-Reply-To: <545141@nixpkgs.nixlore.dev>
References: <545141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545141/commits/21ff12ee0782d7f548439f08a3905d7727d714b0
X-GitHub-Login: donn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With _FORTIFY_SOURCE, codebases using JudySL see any access
to struct hack element scl_Index with an offset >= WORDSIZE as an
out-of-bounds access, causing the program to crash and exit. This
was encountered with GTKWave.

The out-of-bound access check properly handles structs with C99
flexible arrays, however.

I have also turned on the included tests.

See https://github.com/NixOS/nixpkgs/issues/544994 for more background.
---
 pkgs/by-name/ju/judy/no-struct-hack.patch | 19 +++++++++++++++++++
 pkgs/by-name/ju/judy/package.nix          |  9 +++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/ju/judy/no-struct-hack.patch

diff --git a/pkgs/by-name/ju/judy/no-struct-hack.patch b/pkgs/by-name/ju/judy/no-struct-hack.patch
new file mode 100644
index 000000000000..d11f931000fb
--- /dev/null
+++ b/pkgs/by-name/ju/judy/no-struct-hack.patch
@@ -0,0 +1,19 @@
+diff --git a/src/JudySL/JudySL.c b/src/JudySL/JudySL.c
+index d7314a7..6252bab 100644
+--- a/src/JudySL/JudySL.c
++++ b/src/JudySL/JudySL.c
+@@ -184,12 +184,12 @@
+ typedef struct SHORCUTLEAF
+ {
+     Pvoid_t   scl_Pvalue;               // callers value area.
+-    uint8_t   scl_Index[WORDSIZE];      // base Index string.
++    uint8_t   scl_Index[];              // base Index string.
+ } scl_t  , *Pscl_t;
+ 
+ // overhead of the scl_Pvalue only, the scl_Index is calculate elsewhere
+ 
+-#define STRUCTOVD       (sizeof(scl_t) - WORDSIZE)
++#define STRUCTOVD       (sizeof(scl_t))
+ 
+ // How big to malloc a shortcut leaf; stringlen should already include the
+ // trailing null char:
diff --git a/pkgs/by-name/ju/judy/package.nix b/pkgs/by-name/ju/judy/package.nix
index b1387dd6ccff..a90bca0aa47e 100644
--- a/pkgs/by-name/ju/judy/package.nix
+++ b/pkgs/by-name/ju/judy/package.nix
@@ -19,6 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
   depsBuildBuild = [ pkgsBuildBuild.stdenv.cc ];
   patches = [
     ./cross.patch
+    ./no-struct-hack.patch
     # Fix reproducible timestamps.
     ./fix-source-date.patch
   ];
@@ -29,6 +30,14 @@ stdenv.mkDerivation (finalAttrs: {
   # Let's wait for the upstream fix similar to https://sourceforge.net/p/judy/patches/4/
   enableParallelBuilding = false;
 
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+    make -C test check-TESTS
+    runHook postCheck
+  '';
+
   outputs = [
     "out"
     "man"
