From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] which: fix musl build
Date: Mon, 19 Jan 2026 06:44:38 +0000
Message-ID: <481556.patch.cd0288f6b087@nixpkgs.nixlore.dev>
In-Reply-To: <481556@nixpkgs.nixlore.dev>
References: <481556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481556/commits/cd0288f6b08718930e0b09d7c415146b876d5630
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes `nix-build -A pkgsMusl.which`.

the patch was submitted upstream here:
<https://lists.gnu.org/archive/html/which-bugs/2025-03/msg00000.html>

where it's been adopted by musl-based distros like Alpine:
<https://gitlab.alpinelinux.org/alpine/aports/-/blob/0a023cc7baaee9adeddd8559897bf6583c3bdc0e/main/which/gcc15.patch>

the patch is carried in-repo because `which` is an input to `bash`,
so conveniences like `fetchpatch` aren't generally available here.
---
 pkgs/by-name/wh/which/gcc15-musl.patch | 44 ++++++++++++++++++++++++++
 pkgs/by-name/wh/which/package.nix      |  4 +++
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/wh/which/gcc15-musl.patch

diff --git a/pkgs/by-name/wh/which/gcc15-musl.patch b/pkgs/by-name/wh/which/gcc15-musl.patch
new file mode 100644
index 000000000000..c9174df39b0a
--- /dev/null
+++ b/pkgs/by-name/wh/which/gcc15-musl.patch
@@ -0,0 +1,44 @@
+Patch-Source: https://lists.gnu.org/archive/html/which-bugs/2025-03/msg00000.html
+---
+From 16a1647fc26953fab659de5f55d4c0defdfb894f Mon Sep 17 00:00:00 2001
+From: Khem Raj <raj.khem@gmail.com>
+Date: Sat, 22 Mar 2025 17:56:19 -0700
+Subject: [PATCH] getopt: Fix signature of getenv function
+
+This happens on musl systems using GCC 15
+
+../which-2.21/getopt.h:106:12: error: conflicting types for 'getopt'; have 
+'int(void)'
+  106 | extern int getopt ();
+      |            ^~~~~~
+---
+ getopt.c | 2 +-
+ getopt.h | 2 +-
+ 2 files changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/getopt.c b/getopt.c
+index 9ac2ed6..7e14270 100644
+--- a/getopt.c
++++ b/getopt.c
+@@ -205,7 +205,7 @@ static char *posixly_correct;
+ /* Avoid depending on library functions or files
+    whose names are inconsistent.  */
+ 
+-char *getenv();
++char *getenv(const char*);
+ 
+ static char *my_index(str, chr) const char *str;
+ int chr;
+diff --git a/getopt.h b/getopt.h
+index f080053..635fc46 100644
+--- a/getopt.h
++++ b/getopt.h
+@@ -102,7 +102,7 @@ struct option {
+    errors, only prototype getopt for the GNU C library.  */
+ extern int getopt(int argc, char *const *argv, const char *shortopts);
+ #else  /* not __GNU_LIBRARY__ */
+-extern int getopt();
++extern int getopt(int, char * const [], const char *);
+ #endif /* __GNU_LIBRARY__ */
+ extern int getopt_long(int argc, char *const *argv, const char *shortopts, const struct option *longopts, int *longind);
+ extern int getopt_long_only(int argc, char *const *argv, const char *shortopts, const struct option *longopts,
diff --git a/pkgs/by-name/wh/which/package.nix b/pkgs/by-name/wh/which/package.nix
index c03d7a711da9..e6ece9ceea3e 100644
--- a/pkgs/by-name/wh/which/package.nix
+++ b/pkgs/by-name/wh/which/package.nix
@@ -14,6 +14,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-osVYIm/E2eTOMxvS/Tw/F/lVEV0sAORHYYpO+ZeKKnM=";
   };
 
+  patches = [
+    ./gcc15-musl.patch
+  ];
+
   strictDeps = true;
   enableParallelBuilding = true;
 
