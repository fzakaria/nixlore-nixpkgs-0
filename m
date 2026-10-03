From: "MoeLeak" <i@leak.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ltrace: fix demangle test with GCC 16
Date: Sat, 03 Oct 2026 13:26:27 +0000
Message-ID: <569799.patch.d98a368863d5@nixpkgs.nixlore.dev>
In-Reply-To: <569799@nixpkgs.nixlore.dev>
References: <569799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569799/commits/d98a368863d504fb745101a137df7929cf906ba1
X-GitHub-Login: moeleak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCC 16 defaults to C++20, which deprecates volatile-qualified return
types. The resulting -Wvolatile warning makes DejaGnu treat the demangle
test case as a compile failure, which fails 15 tests.

Vendor the fix from the open upstream merge request, which drops the
qualifier from the test sources, so it remains available if the upstream
commit is squashed or rebased.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/lt/ltrace/demangle-gcc16.patch | 48 +++++++++++++++++++++
 pkgs/by-name/lt/ltrace/package.nix          |  3 ++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/lt/ltrace/demangle-gcc16.patch

diff --git a/pkgs/by-name/lt/ltrace/demangle-gcc16.patch b/pkgs/by-name/lt/ltrace/demangle-gcc16.patch
new file mode 100644
index 000000000000..a9a94abdd1fc
--- /dev/null
+++ b/pkgs/by-name/lt/ltrace/demangle-gcc16.patch
@@ -0,0 +1,48 @@
+From 4dd63658b42db7f13119019c230056f1b1d0efbe Mon Sep 17 00:00:00 2001
+From: Hiroaki Tagawa <tagawa0525@gmail.com>
+Date: Thu, 1 Oct 2026 01:16:11 +0900
+Subject: [PATCH] fix(testsuite): drop volatile from Fv_Vi return type in
+ demangle test
+
+gcc 16 warns "'volatile'-qualified return type is deprecated" (C++20,
+-Wvolatile) for demangle-lib.cpp. The test harness treats any compiler
+output as a failure, so demangle.exp fails to build its test binary and
+all of its checks fail.
+
+The return type is not part of an Itanium-mangled function name, so the
+qualifier does not affect what the test checks (the demangled name
+Fv_Vi()). Drop it from both the definition and the declaration.
+---
+ testsuite/ltrace.minor/demangle-lib.cpp | 2 +-
+ testsuite/ltrace.minor/demangle.cpp     | 2 +-
+ 2 files changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/testsuite/ltrace.minor/demangle-lib.cpp b/testsuite/ltrace.minor/demangle-lib.cpp
+index 3091f31..fe60e6c 100644
+--- a/testsuite/ltrace.minor/demangle-lib.cpp
++++ b/testsuite/ltrace.minor/demangle-lib.cpp
+@@ -20,7 +20,7 @@ unsigned short Fv_Us(void) 	{ return 0; }
+ int Fv_i(void) 			{ return 0; }
+ const int Fv_Ci(void) 		{ return 0; }
+ unsigned int Fv_Ui(void) 	{ return 0; }
+-volatile int Fv_Vi(void) 	{ return 0; }
++int Fv_Vi(void) 	{ return 0; }
+ long Fv_l(void) 		{ return 0; }
+ unsigned long Fv_Ul(void) 	{ return 0; }
+ float Fv_f(void) 		{ return 0; }
+diff --git a/testsuite/ltrace.minor/demangle.cpp b/testsuite/ltrace.minor/demangle.cpp
+index 14cc9f6..0df7e39 100644
+--- a/testsuite/ltrace.minor/demangle.cpp
++++ b/testsuite/ltrace.minor/demangle.cpp
+@@ -23,7 +23,7 @@ extern unsigned short Fv_Us(void);
+ extern int Fv_i(void);
+ extern const int Fv_Ci(void);
+ extern unsigned int Fv_Ui(void);
+-extern volatile int Fv_Vi(void);
++extern int Fv_Vi(void);
+ extern long Fv_l(void);
+ extern unsigned long Fv_Ul(void);
+ extern float Fv_f(void) ;
+-- 
+GitLab
+
diff --git a/pkgs/by-name/lt/ltrace/package.nix b/pkgs/by-name/lt/ltrace/package.nix
index 6f560646c8e6..1e261af2d54c 100644
--- a/pkgs/by-name/lt/ltrace/package.nix
+++ b/pkgs/by-name/lt/ltrace/package.nix
@@ -58,6 +58,9 @@ stdenv.mkDerivation {
       url = "https://gitlab.com/cespedes/ltrace/-/commit/d888b448740abd4d5846535ef1dc5ba1c74a134a.patch";
       hash = "sha256-9XAeulMUUvLh6Q9ppSL6d5kA2UPPyzCjwibcXH260Bo=";
     })
+    # fix demangle test with GCC 16
+    # https://gitlab.com/cespedes/ltrace/-/merge_requests/112
+    ./demangle-gcc16.patch
   ];
 
   doCheck = true;
