From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libui-ng: fix tests with cmocka 2
Date: Fri, 09 Jan 2026 20:30:01 +0000
Message-ID: <478521.patch.ec6d5ab183ed@nixpkgs.nixlore.dev>
In-Reply-To: <478521@nixpkgs.nixlore.dev>
References: <478521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478521/commits/ec6d5ab183edf38fe8a8a576991b7e3a8f506838
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related to: https://github.com/NixOS/nixpkgs/pull/467954
Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 ...01-Remove-cm_print_error-declaration.patch | 32 +++++++++++++++++++
 pkgs/by-name/li/libui-ng/package.nix          |  3 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/li/libui-ng/0001-Remove-cm_print_error-declaration.patch

diff --git a/pkgs/by-name/li/libui-ng/0001-Remove-cm_print_error-declaration.patch b/pkgs/by-name/li/libui-ng/0001-Remove-cm_print_error-declaration.patch
new file mode 100644
index 000000000000..59442cc37491
--- /dev/null
+++ b/pkgs/by-name/li/libui-ng/0001-Remove-cm_print_error-declaration.patch
@@ -0,0 +1,32 @@
+From 5bfab42bc531e40d99ea88a1fb7662c8388ee833 Mon Sep 17 00:00:00 2001
+From: Marcin Serwin <marcin@serwin.dev>
+Date: Fri, 9 Jan 2026 21:23:39 +0100
+Subject: [PATCH] Remove cm_print_error declaration
+
+With CMocka 2.0.0 this `cm_print_error` is now a macro so using it as
+a function name causes syntax errors. I've checked that 1.1.8 has this
+declaration in `cmocka.h` header so it seems to no longer be needed even
+with the older version.
+
+Signed-off-by: Marcin Serwin <marcin@serwin.dev>
+---
+ test/unit/drawmatrix.c | 3 ---
+ 1 file changed, 3 deletions(-)
+
+diff --git a/test/unit/drawmatrix.c b/test/unit/drawmatrix.c
+index 2e263fc0..49623388 100644
+--- a/test/unit/drawmatrix.c
++++ b/test/unit/drawmatrix.c
+@@ -15,9 +15,6 @@ static int compareDouble(double a, double b, double epsilon)
+ 	return diff <= epsilon * eps_scale;
+ }
+ 
+-// It's not defined in cmocka.h but exists in cmocka.c
+-void cm_print_error(const char * const format, ...);
+-
+ // Check if a == b without aborting the test.
+ static int expectDoubleEqual(double a, double b, int first_error, const char* error_prefix)
+ {
+-- 
+2.52.0
+
diff --git a/pkgs/by-name/li/libui-ng/package.nix b/pkgs/by-name/li/libui-ng/package.nix
index ea10918f06e0..3c3f273c3012 100644
--- a/pkgs/by-name/li/libui-ng/package.nix
+++ b/pkgs/by-name/li/libui-ng/package.nix
@@ -23,6 +23,9 @@ stdenv.mkDerivation {
 
   patches = [
     ./darwin-no-universal.patch
+
+    # https://github.com/libui-ng/libui-ng/pull/348
+    ./0001-Remove-cm_print_error-declaration.patch
   ];
 
   nativeBuildInputs = [
