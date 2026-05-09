From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] creduce: migrate to by-name
Date: Sat, 09 May 2026 04:30:55 +0000
Message-ID: <518263.patch.3e46802cf57d@nixpkgs.nixlore.dev>
In-Reply-To: <518263@nixpkgs.nixlore.dev>
References: <518263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518263/commits/3e46802cf57d51836fcd039c4987f0e5cd7f9065
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/creduce/fix-gcc15.patch       | 53 +++++++++++
 pkgs/by-name/cr/creduce/package.nix           | 89 +++++++++++++++++++
 .../tools/misc/creduce/default.nix            | 87 ------------------
 .../tools/misc/creduce/fix-gcc15.patch        | 53 -----------
 pkgs/top-level/all-packages.nix               |  4 -
 5 files changed, 142 insertions(+), 144 deletions(-)
 create mode 100644 pkgs/by-name/cr/creduce/fix-gcc15.patch
 create mode 100644 pkgs/by-name/cr/creduce/package.nix
 delete mode 100644 pkgs/development/tools/misc/creduce/default.nix
 delete mode 100644 pkgs/development/tools/misc/creduce/fix-gcc15.patch

diff --git a/pkgs/by-name/cr/creduce/fix-gcc15.patch b/pkgs/by-name/cr/creduce/fix-gcc15.patch
new file mode 100644
index 000000000000..42bd32aae05d
--- /dev/null
+++ b/pkgs/by-name/cr/creduce/fix-gcc15.patch
@@ -0,0 +1,53 @@
+From 1c715fef9113d5a5291694eab739d4a743ab08d5 Mon Sep 17 00:00:00 2001
+From: Bradley Walters <oss@walters.app>
+Date: Fri, 2 Jan 2026 22:02:30 -0800
+Subject: [PATCH] unifdef: constexpr is reserved in C23
+
+---
+ unifdef/unifdef.c | 10 +++++-----
+ 1 file changed, 5 insertions(+), 5 deletions(-)
+
+diff --git a/unifdef/unifdef.c b/unifdef/unifdef.c
+index 5c67cd44..692a1640 100644
+--- a/unifdef/unifdef.c
++++ b/unifdef/unifdef.c
+@@ -201,7 +201,7 @@ static int              depth;			/* current #if nesting */
+ static int              delcount;		/* count of deleted lines */
+ static unsigned         blankcount;		/* count of blank lines */
+ static unsigned         blankmax;		/* maximum recent blankcount */
+-static bool             constexpr;		/* constant #if expression */
++static bool             isconstexpr;		/* constant #if expression */
+ static bool             zerosyms;		/* to format symdepth output */
+ static bool             firstsym;		/* ditto */
+ 
+@@ -1078,7 +1078,7 @@ eval_unary(const struct ops *ops, long *valp, const char **cpp)
+ 			*valp = (value[sym] != NULL);
+ 			lt = *valp ? LT_TRUE : LT_FALSE;
+ 		}
+-		constexpr = false;
++		isconstexpr = false;
+ 	} else if (!endsym(*cp)) {
+ 		debug("eval%d symbol", prec(ops));
+ 		sym = findsym(&cp);
+@@ -1095,7 +1095,7 @@ eval_unary(const struct ops *ops, long *valp, const char **cpp)
+ 			lt = *valp ? LT_TRUE : LT_FALSE;
+ 			cp = skipargs(cp);
+ 		}
+-		constexpr = false;
++		isconstexpr = false;
+ 	} else {
+ 		debug("eval%d bad expr", prec(ops));
+ 		return (LT_ERROR);
+@@ -1162,10 +1162,10 @@ ifeval(const char **cpp)
+ 	long val = 0;
+ 
+ 	debug("eval %s", *cpp);
+-	constexpr = killconsts ? false : true;
++	isconstexpr = killconsts ? false : true;
+ 	ret = eval_table(eval_ops, &val, cpp);
+ 	debug("eval = %d", val);
+-	return (constexpr ? LT_IF : ret == LT_ERROR ? LT_IF : ret);
++	return (isconstexpr ? LT_IF : ret == LT_ERROR ? LT_IF : ret);
+ }
+ 
+ /*
diff --git a/pkgs/by-name/cr/creduce/package.nix b/pkgs/by-name/cr/creduce/package.nix
new file mode 100644
index 000000000000..03f135937da5
--- /dev/null
+++ b/pkgs/by-name/cr/creduce/package.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  makeWrapper,
+  llvmPackages_18,
+  flex,
+  zlib,
+  perlPackages,
+  util-linux,
+}:
+let
+  llvmPackages = llvmPackages_18;
+in
+
+stdenv.mkDerivation {
+  pname = "creduce";
+  version = "2.10.0-unstable-2024-06-01";
+
+  src = fetchFromGitHub {
+    owner = "csmith-project";
+    repo = "creduce";
+    rev = "31e855e290970cba0286e5032971509c0e7c0a80";
+    hash = "sha256-RbxFqZegsCxnUaIIA5OfTzx1wflCPeF+enQt90VwMgA=";
+  };
+
+  patches = [
+    # https://github.com/csmith-project/creduce/pull/290
+    ./fix-gcc15.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace {clex,clang_delta,delta,unifdef,creduce,.}/CMakeLists.txt --replace-fail \
+    "cmake_minimum_required(VERSION 2.8.12)" "cmake_minimum_required(VERSION 3.10)"
+  ''
+  +
+    # On Linux, c-reduce's preferred way to reason about
+    # the cpu architecture/topology is to use 'lscpu',
+    # so let's make sure it knows where to find it:
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      substituteInPlace creduce/creduce_utils.pm --replace-fail \
+        lscpu ${util-linux}/bin/lscpu
+    '';
+
+  nativeBuildInputs = [
+    cmake
+    makeWrapper
+    llvmPackages.llvm.dev
+  ];
+  buildInputs = [
+    # Ensure stdenv's CC is on PATH before clang-unwrapped
+    stdenv.cc
+    # Actual deps:
+    llvmPackages.llvm
+    llvmPackages.libclang
+    flex
+    zlib
+  ]
+  ++ (with perlPackages; [
+    perl
+    ExporterLite
+    FileWhich
+    GetoptTabular
+    RegexpCommon
+    TermReadKey
+  ]);
+
+  postInstall = ''
+    wrapProgram $out/bin/creduce --prefix PERL5LIB : "$PERL5LIB"
+  '';
+
+  meta = {
+    description = "C program reducer";
+    mainProgram = "creduce";
+    homepage = "https://embed.cs.utah.edu/creduce";
+    # Officially, the license is: https://github.com/csmith-project/creduce/blob/master/COPYING
+    license = lib.licenses.ncsa;
+    longDescription = ''
+      C-Reduce is a tool that takes a large C or C++ program that has a
+      property of interest (such as triggering a compiler bug) and
+      automatically produces a much smaller C/C++ program that has the same
+      property.  It is intended for use by people who discover and report
+      bugs in compilers and other tools that process C/C++ code.
+    '';
+    maintainers = [ ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/development/tools/misc/creduce/default.nix b/pkgs/development/tools/misc/creduce/default.nix
deleted file mode 100644
index 731e5b457099..000000000000
--- a/pkgs/development/tools/misc/creduce/default.nix
+++ /dev/null
@@ -1,87 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  makeWrapper,
-  llvm,
-  libclang,
-  flex,
-  zlib,
-  perlPackages,
-  util-linux,
-}:
-
-stdenv.mkDerivation {
-  pname = "creduce";
-  version = "2.10.0-unstable-2024-06-01";
-
-  src = fetchFromGitHub {
-    owner = "csmith-project";
-    repo = "creduce";
-    rev = "31e855e290970cba0286e5032971509c0e7c0a80";
-    hash = "sha256-RbxFqZegsCxnUaIIA5OfTzx1wflCPeF+enQt90VwMgA=";
-  };
-
-  patches = [
-    # https://github.com/csmith-project/creduce/pull/290
-    ./fix-gcc15.patch
-  ];
-
-  postPatch = ''
-    substituteInPlace {clex,clang_delta,delta,unifdef,creduce,.}/CMakeLists.txt --replace-fail \
-    "cmake_minimum_required(VERSION 2.8.12)" "cmake_minimum_required(VERSION 3.10)"
-  ''
-  +
-    # On Linux, c-reduce's preferred way to reason about
-    # the cpu architecture/topology is to use 'lscpu',
-    # so let's make sure it knows where to find it:
-    lib.optionalString stdenv.hostPlatform.isLinux ''
-      substituteInPlace creduce/creduce_utils.pm --replace-fail \
-        lscpu ${util-linux}/bin/lscpu
-    '';
-
-  nativeBuildInputs = [
-    cmake
-    makeWrapper
-    llvm.dev
-  ];
-  buildInputs = [
-    # Ensure stdenv's CC is on PATH before clang-unwrapped
-    stdenv.cc
-    # Actual deps:
-    llvm
-    libclang
-    flex
-    zlib
-  ]
-  ++ (with perlPackages; [
-    perl
-    ExporterLite
-    FileWhich
-    GetoptTabular
-    RegexpCommon
-    TermReadKey
-  ]);
-
-  postInstall = ''
-    wrapProgram $out/bin/creduce --prefix PERL5LIB : "$PERL5LIB"
-  '';
-
-  meta = {
-    description = "C program reducer";
-    mainProgram = "creduce";
-    homepage = "https://embed.cs.utah.edu/creduce";
-    # Officially, the license is: https://github.com/csmith-project/creduce/blob/master/COPYING
-    license = lib.licenses.ncsa;
-    longDescription = ''
-      C-Reduce is a tool that takes a large C or C++ program that has a
-      property of interest (such as triggering a compiler bug) and
-      automatically produces a much smaller C/C++ program that has the same
-      property.  It is intended for use by people who discover and report
-      bugs in compilers and other tools that process C/C++ code.
-    '';
-    maintainers = [ ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/development/tools/misc/creduce/fix-gcc15.patch b/pkgs/development/tools/misc/creduce/fix-gcc15.patch
deleted file mode 100644
index 42bd32aae05d..000000000000
--- a/pkgs/development/tools/misc/creduce/fix-gcc15.patch
+++ /dev/null
@@ -1,53 +0,0 @@
-From 1c715fef9113d5a5291694eab739d4a743ab08d5 Mon Sep 17 00:00:00 2001
-From: Bradley Walters <oss@walters.app>
-Date: Fri, 2 Jan 2026 22:02:30 -0800
-Subject: [PATCH] unifdef: constexpr is reserved in C23
-
----
- unifdef/unifdef.c | 10 +++++-----
- 1 file changed, 5 insertions(+), 5 deletions(-)
-
-diff --git a/unifdef/unifdef.c b/unifdef/unifdef.c
-index 5c67cd44..692a1640 100644
---- a/unifdef/unifdef.c
-+++ b/unifdef/unifdef.c
-@@ -201,7 +201,7 @@ static int              depth;			/* current #if nesting */
- static int              delcount;		/* count of deleted lines */
- static unsigned         blankcount;		/* count of blank lines */
- static unsigned         blankmax;		/* maximum recent blankcount */
--static bool             constexpr;		/* constant #if expression */
-+static bool             isconstexpr;		/* constant #if expression */
- static bool             zerosyms;		/* to format symdepth output */
- static bool             firstsym;		/* ditto */
- 
-@@ -1078,7 +1078,7 @@ eval_unary(const struct ops *ops, long *valp, const char **cpp)
- 			*valp = (value[sym] != NULL);
- 			lt = *valp ? LT_TRUE : LT_FALSE;
- 		}
--		constexpr = false;
-+		isconstexpr = false;
- 	} else if (!endsym(*cp)) {
- 		debug("eval%d symbol", prec(ops));
- 		sym = findsym(&cp);
-@@ -1095,7 +1095,7 @@ eval_unary(const struct ops *ops, long *valp, const char **cpp)
- 			lt = *valp ? LT_TRUE : LT_FALSE;
- 			cp = skipargs(cp);
- 		}
--		constexpr = false;
-+		isconstexpr = false;
- 	} else {
- 		debug("eval%d bad expr", prec(ops));
- 		return (LT_ERROR);
-@@ -1162,10 +1162,10 @@ ifeval(const char **cpp)
- 	long val = 0;
- 
- 	debug("eval %s", *cpp);
--	constexpr = killconsts ? false : true;
-+	isconstexpr = killconsts ? false : true;
- 	ret = eval_table(eval_ops, &val, cpp);
- 	debug("eval = %d", val);
--	return (constexpr ? LT_IF : ret == LT_ERROR ? LT_IF : ret);
-+	return (isconstexpr ? LT_IF : ret == LT_ERROR ? LT_IF : ret);
- }
- 
- /*
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 001ee576682d..1a3c94cfb214 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5542,10 +5542,6 @@ with pkgs;
 
   credstash = with python3Packages; toPythonApplication credstash;
 
-  creduce = callPackage ../development/tools/misc/creduce {
-    inherit (llvmPackages_18) llvm libclang;
-  };
-
   css-html-js-minify = with python3Packages; toPythonApplication css-html-js-minify;
 
   cvise = python3Packages.callPackage ../development/tools/misc/cvise {
