From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gccNGPackages_15.gcc: better pname based on langs
Date: Tue, 15 Jul 2025 04:57:31 +0000
Message-ID: <425294.patch.9610dd03ddc4@nixpkgs.nixlore.dev>
In-Reply-To: <425294@nixpkgs.nixlore.dev>
References: <425294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425294/commits/9610dd03ddc42ae9dcf451ff52dc5a9850cd4bc8
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/gcc/ng/common/gcc/default.nix   | 38 ++++++++++---------
 1 file changed, 21 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/compilers/gcc/ng/common/gcc/default.nix b/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
index 76454ebcaa99..1c9da0841f77 100644
--- a/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
@@ -37,9 +37,28 @@
 let
   inherit (stdenv) targetPlatform hostPlatform;
   targetPrefix = lib.optionalString (targetPlatform != hostPlatform) "${targetPlatform.config}-";
+
+  langs =
+    lib.optional langC "c"
+    ++ lib.optional langCC "c++"
+    ++ lib.optional langD "d"
+    ++ lib.optional langFortran "fortran"
+    ++ lib.optional langJava "java"
+    ++ lib.optional langAda "ada"
+    ++ lib.optional langGo "go"
+    ++ lib.optional langObjC "objc"
+    ++ lib.optional langObjCpp "obj-c++"
+    ++ lib.optional langJit "jit";
 in
 stdenv.mkDerivation (finalAttrs: {
-  pname = "${targetPrefix}${if langFortran then "gfortran" else "gcc"}";
+  pname = "${targetPrefix}${
+    if (lib.length langs == 2 && langC && langCC) || (lib.length langs == 1 && (langC || langCC)) then
+      "gcc"
+    else if lib.length langs == 1 then
+      "g${lib.elemAt langs 0}"
+    else
+      "gcc-${lib.concatStrings (lib.intersperse "-" langs)}"
+  }";
   inherit version;
 
   src = monorepoSrc;
@@ -175,22 +194,7 @@ stdenv.mkDerivation (finalAttrs: {
       "--disable-multilib"
       "--disable-nls"
       "--disable-shared"
-      "--enable-languages=${
-        lib.concatStrings (
-          lib.intersperse "," (
-            lib.optional langC "c"
-            ++ lib.optional langCC "c++"
-            ++ lib.optional langD "d"
-            ++ lib.optional langFortran "fortran"
-            ++ lib.optional langJava "java"
-            ++ lib.optional langAda "ada"
-            ++ lib.optional langGo "go"
-            ++ lib.optional langObjC "objc"
-            ++ lib.optional langObjCpp "obj-c++"
-            ++ lib.optional langJit "jit"
-          )
-        )
-      }"
+      "--enable-languages=${lib.concatStrings (lib.intersperse "," langs)}"
       (lib.withFeature (isl != null) "isl")
       "--without-headers"
       "--with-gnu-as"
