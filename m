From: "Linus Vettiger" <linus4123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome2.ORBit2: fix the build on aarch64-darwin
Date: Sun, 16 Nov 2025 11:04:05 +0000
Message-ID: <462192.patch.4943f4e62b01@nixpkgs.nixlore.dev>
In-Reply-To: <462192@nixpkgs.nixlore.dev>
References: <462192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462192/commits/4943f4e62b0101375b976a4ad6f38c1536540221
X-GitHub-Login: Linschlager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome-2/platform/ORBit2/default.nix       |   2 +
 .../platform/ORBit2/implicit-int.patch        | 122 ++++++++++++++++++
 2 files changed, 124 insertions(+)
 create mode 100644 pkgs/desktops/gnome-2/platform/ORBit2/implicit-int.patch

diff --git a/pkgs/desktops/gnome-2/platform/ORBit2/default.nix b/pkgs/desktops/gnome-2/platform/ORBit2/default.nix
index 6c769138a1f6..c23663acbc7f 100644
--- a/pkgs/desktops/gnome-2/platform/ORBit2/default.nix
+++ b/pkgs/desktops/gnome-2/platform/ORBit2/default.nix
@@ -20,6 +20,8 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
 
+  patches = [ ./implicit-int.patch ];
+
   # Processing file orbit-interface.idl
   # sh: gcc: not found
   # output does not contain binaries for build
diff --git a/pkgs/desktops/gnome-2/platform/ORBit2/implicit-int.patch b/pkgs/desktops/gnome-2/platform/ORBit2/implicit-int.patch
new file mode 100644
index 000000000000..b34ba2d47e25
--- /dev/null
+++ b/pkgs/desktops/gnome-2/platform/ORBit2/implicit-int.patch
@@ -0,0 +1,122 @@
+Fix:
+
+error: type specifier missing, defaults to 'int'; ISO C99 and later do not support implicit int [-Wimplicit-int]
+--- a/configure	2024-09-30 16:47:50.000000000 -0500
++++ b/configure	2024-09-30 16:53:58.000000000 -0500
+@@ -12346,7 +12346,7 @@
+   cat confdefs.h - <<_ACEOF >conftest.$ac_ext
+ /* end confdefs.h.  */
+  #include <stdio.h>
+-             main ()
++             int main(void)
+              {
+                return 0;
+              }
+@@ -12387,7 +12387,7 @@
+ 			typedef struct {char s1;} CORBA_struct;
+ 			typedef void *CORBA_pointer;
+ 			struct test {char s1; CORBA_octet s2;};
+-			main()
++			int main(void)
+ 			{
+ 			FILE *f=fopen("conftestval", "w");
+ 			if (!f) exit(1);
+@@ -12434,7 +12434,7 @@
+ 			typedef struct {char s1;} CORBA_struct;
+ 			typedef void *CORBA_pointer;
+ 			struct test {char s1; CORBA_boolean s2;};
+-			main()
++			int main(void)
+ 			{
+ 			FILE *f=fopen("conftestval", "w");
+ 			if (!f) exit(1);
+@@ -12481,7 +12481,7 @@
+ 			typedef struct {char s1;} CORBA_struct;
+ 			typedef void *CORBA_pointer;
+ 			struct test {char s1; CORBA_char s2;};
+-			main()
++			int main(void)
+ 			{
+ 			FILE *f=fopen("conftestval", "w");
+ 			if (!f) exit(1);
+@@ -12528,7 +12528,7 @@
+ 			typedef struct {char s1;} CORBA_struct;
+ 			typedef void *CORBA_pointer;
+ 			struct test {char s1; CORBA_wchar s2;};
+-			main()
++			int main(void)
+ 			{
+ 			FILE *f=fopen("conftestval", "w");
+ 			if (!f) exit(1);
+@@ -12575,7 +12575,7 @@
+ 			typedef struct {char s1;} CORBA_struct;
+ 			typedef void *CORBA_pointer;
+ 			struct test {char s1; CORBA_short s2;};
+-			main()
++			int main(void)
+ 			{
+ 			FILE *f=fopen("conftestval", "w");
+ 			if (!f) exit(1);
+@@ -12622,7 +12622,7 @@
+ 			typedef struct {char s1;} CORBA_struct;
+ 			typedef void *CORBA_pointer;
+ 			struct test {char s1; CORBA_long s2;};
+-			main()
++			int main(void)
+ 			{
+ 			FILE *f=fopen("conftestval", "w");
+ 			if (!f) exit(1);
+@@ -12669,7 +12669,7 @@
+ 			typedef struct {char s1;} CORBA_struct;
+ 			typedef void *CORBA_pointer;
+ 			struct test {char s1; CORBA_long_long s2;};
+-			main()
++			int main(void)
+ 			{
+ 			FILE *f=fopen("conftestval", "w");
+ 			if (!f) exit(1);
+@@ -12716,7 +12716,7 @@
+ 			typedef struct {char s1;} CORBA_struct;
+ 			typedef void *CORBA_pointer;
+ 			struct test {char s1; CORBA_float s2;};
+-			main()
++			int main(void)
+ 			{
+ 			FILE *f=fopen("conftestval", "w");
+ 			if (!f) exit(1);
+@@ -12763,7 +12763,7 @@
+ 			typedef struct {char s1;} CORBA_struct;
+ 			typedef void *CORBA_pointer;
+ 			struct test {char s1; CORBA_double s2;};
+-			main()
++			int main(void)
+ 			{
+ 			FILE *f=fopen("conftestval", "w");
+ 			if (!f) exit(1);
+@@ -12810,7 +12810,7 @@
+ 			typedef struct {char s1;} CORBA_struct;
+ 			typedef void *CORBA_pointer;
+ 			struct test {char s1; CORBA_long_double s2;};
+-			main()
++			int main(void)
+ 			{
+ 			FILE *f=fopen("conftestval", "w");
+ 			if (!f) exit(1);
+@@ -12857,7 +12857,7 @@
+ 			typedef struct {char s1;} CORBA_struct;
+ 			typedef void *CORBA_pointer;
+ 			struct test {char s1; CORBA_struct s2;};
+-			main()
++			int main(void)
+ 			{
+ 			FILE *f=fopen("conftestval", "w");
+ 			if (!f) exit(1);
+@@ -12904,7 +12904,7 @@
+ 			typedef struct {char s1;} CORBA_struct;
+ 			typedef void *CORBA_pointer;
+ 			struct test {char s1; CORBA_pointer s2;};
+-			main()
++			int main(void)
+ 			{
+ 			FILE *f=fopen("conftestval", "w");
+ 			if (!f) exit(1);
