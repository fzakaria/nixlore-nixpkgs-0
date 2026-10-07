From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc: fix miscompilation on loongarch64-linux
Date: Wed, 07 Oct 2026 06:40:51 +0000
Message-ID: <571194.patch.28b0a883036e@nixpkgs.nixlore.dev>
In-Reply-To: <571194@nixpkgs.nixlore.dev>
References: <571194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571194/commits/28b0a883036ebb85fb246be86ff5b188e8ed2a36
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...arch-fix-miscompile-of-both_non_zero.patch | 111 ++++++++++++++++++
 .../compilers/gcc/patches/default.nix         |   4 +
 2 files changed, 115 insertions(+)
 create mode 100644 pkgs/development/compilers/gcc/patches/16/loongarch-fix-miscompile-of-both_non_zero.patch

diff --git a/pkgs/development/compilers/gcc/patches/16/loongarch-fix-miscompile-of-both_non_zero.patch b/pkgs/development/compilers/gcc/patches/16/loongarch-fix-miscompile-of-both_non_zero.patch
new file mode 100644
index 000000000000..7ecde4562cb4
--- /dev/null
+++ b/pkgs/development/compilers/gcc/patches/16/loongarch-fix-miscompile-of-both_non_zero.patch
@@ -0,0 +1,111 @@
+From 3c902c5144ff29f5d92f2d5924bb38ec3c882983 Mon Sep 17 00:00:00 2001
+From: Xi Ruoyao <xry111@xry111.site>
+Date: Mon, 31 Aug 2026 16:18:12 +0800
+Subject: [PATCH] LoongArch: fix miscompile of both_non_zero{,_subreg} when
+ operands[0] == operands[2] [PR 127153]
+
+Here operands[0] is written before the instruction is finished using
+operands[2] so it cannot lie in a register that is read by the
+instruction.  Thus it should be an earlyclobber operand.  As operands[1]
+is only used before the early result is written, it can be tied to the
+earlyclobber operand so explicitly allow doing so.
+
+Defer the split after reload as constrants do not apply to pseudos.
+
+	PR target/127153
+
+gcc/
+
+	* config/loongarch/loongarch.md (both_non_zero): Defer the split
+	post reload and add constraint to ensure operands[0] and
+	operands[2] are in different hard registers.
+	(both_non_zero_subreg): Likewise.
+
+gcc/testsuite/
+
+	* c-c++-common/pr127153.c: New test.
+
+(cherry picked from commit 85c39785487e242162cdc28675b334ad23951edb)
+---
+ gcc/config/loongarch/loongarch.md     | 12 +++++------
+ gcc/testsuite/c-c++-common/pr127153.c | 31 +++++++++++++++++++++++++++
+ 2 files changed, 37 insertions(+), 6 deletions(-)
+ create mode 100644 gcc/testsuite/c-c++-common/pr127153.c
+
+diff --git a/gcc/config/loongarch/loongarch.md b/gcc/config/loongarch/loongarch.md
+index e9f8c808448c9..6c20984492bbf 100644
+--- a/gcc/config/loongarch/loongarch.md
++++ b/gcc/config/loongarch/loongarch.md
+@@ -2723,14 +2723,14 @@
+    (set_attr "mode" "<GPR:MODE>")])
+ 
+ (define_insn_and_split "both_non_zero"
+-  [(set (match_operand:DI 0 "register_operand" "=r")
+-	(and:DI (ne:DI (match_operand:DI 1 "register_operand" "r")
++  [(set (match_operand:DI 0 "register_operand" "=&r")
++	(and:DI (ne:DI (match_operand:DI 1 "register_operand" "r0")
+ 		       (const_int 0))
+ 		(ne:DI (match_operand:DI 2 "register_operand" "r")
+ 		       (const_int 0))))]
+   "TARGET_64BIT"
+   "#"
+-  "&& true"
++  "&& reload_completed"
+   [(set (match_dup 0)
+ 	(ne:DI (match_dup 1) (const_int 0)))
+    (set (match_dup 0)
+@@ -2739,14 +2739,14 @@
+ 			 (const_int 0)))])
+ 
+ (define_insn_and_split "both_non_zero_subreg"
+-  [(set (match_operand:DI 0 "register_operand" "=r")
+-	(and:DI (subreg:DI (ne:SI (match_operand:DI 1 "register_operand" "r")
++  [(set (match_operand:DI 0 "register_operand" "=&r")
++	(and:DI (subreg:DI (ne:SI (match_operand:DI 1 "register_operand" "r0")
+ 				  (const_int 0)) 0)
+ 		(subreg:DI (ne:SI (match_operand:DI 2 "register_operand" "r")
+ 				  (const_int 0)) 0)))]
+   "TARGET_64BIT"
+   "#"
+-  "&& true"
++  "&& reload_completed"
+   [(set (match_dup 0)
+ 	(ne:DI (match_dup 1) (const_int 0)))
+    (set (match_dup 0)
+diff --git a/gcc/testsuite/c-c++-common/pr127153.c b/gcc/testsuite/c-c++-common/pr127153.c
+new file mode 100644
+index 0000000000000..5c8422d9b5642
+--- /dev/null
++++ b/gcc/testsuite/c-c++-common/pr127153.c
+@@ -0,0 +1,31 @@
++/* { dg-do run } */
++/* { dg-options "-O2" } */
++
++__attribute__ ((noipa)) static int
++a ()
++{
++  return 0;
++}
++
++__attribute__ ((noipa)) static int
++b ()
++{
++  return 1;
++}
++
++__attribute__ ((noipa)) static int
++calc (int cond)
++{
++  int v = a ();
++  if (cond)
++    return b () && v;
++  return v;
++}
++
++int
++main ()
++{
++  int r = calc (1);
++  if (r)
++    __builtin_trap ();
++}
diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
index 4d5ffabe73a3..da755e061201 100644
--- a/pkgs/development/compilers/gcc/patches/default.nix
+++ b/pkgs/development/compilers/gcc/patches/default.nix
@@ -31,6 +31,7 @@
 let
   atLeast15 = lib.versionAtLeast version "15";
   atLeast14 = lib.versionAtLeast version "14";
+  is16 = majorVersion == "16";
   is15 = majorVersion == "15";
   is14 = majorVersion == "14";
   is13 = majorVersion == "13";
@@ -104,6 +105,9 @@ optionals noSysDirs (
 # c++tools: Don't check --enable-default-pie.
 # --enable-default-pie breaks bootstrap gcc otherwise, because libiberty.a is not found
 ++ optional (is14 || is15) ./c++tools-dont-check-enable-default-pie.patch
+# LoongArch: fix miscompile of both_non_zero{,_subreg} when operands[0] == operands[2]
+# See https://gcc.gnu.org/bugzilla/show_bug.cgi?id=127153
+++ optional is16 ./16/loongarch-fix-miscompile-of-both_non_zero.patch
 
 ## 2. Patches relevant on specific platforms ####################################
 
