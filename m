From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] time: fix build on non-Linux
Date: Thu, 16 Oct 2025 18:43:30 +0000
Message-ID: <452676.patch.2ab5c82da0a3@nixpkgs.nixlore.dev>
In-Reply-To: <452676@nixpkgs.nixlore.dev>
References: <452676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452676/commits/2ab5c82da0a39ba51b04194f943c9bdbe2d31528
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch applied in https://github.com/NixOS/nixpkgs/pull/442631 uses
`__sighandler_t`, which is glibc-specific. This alternate patch posted
to the bug-time mailing list fixes the issue in a more portable way.
---
 pkgs/by-name/ti/time/c23-fix.patch | 35 ++++++++++++++++++++++++++++++
 pkgs/by-name/ti/time/package.nix   |  5 +----
 2 files changed, 36 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/ti/time/c23-fix.patch

diff --git a/pkgs/by-name/ti/time/c23-fix.patch b/pkgs/by-name/ti/time/c23-fix.patch
new file mode 100644
index 000000000000..adcf80a2507d
--- /dev/null
+++ b/pkgs/by-name/ti/time/c23-fix.patch
@@ -0,0 +1,35 @@
+Source: https://lists.gnu.org/archive/html/bug-time/2025-10/msg00000.html
+From: Marcin Serwin
+Date: Thu, 2 Oct 2025 19:30:12 +0200
+Subject: [PATCH] time: fix sighandler prototype for C23
+
+In C23 functions with empty argument list in the prototype are treated
+as taking no arguments. This means that the `int` argument of the
+sighandler must be specified explicitly or the code will fail to
+compile due to mismatched function type.
+
+Signed-off-by: Marcin Serwin <marcin@serwin.dev>
+---
+This fixes the same issue as
+<https://lists.gnu.org/archive/html/bug-time/2025-01/msg00000.html> and
+<https://lists.gnu.org/archive/html/bug-time/2025-03/msg00000.html> but does not
+rely on `sighandler_t` which is a GNU extension.
+
+ src/time.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/time.c b/src/time.c
+index 7b401bc..88287dd 100644
+--- a/src/time.c
++++ b/src/time.c
+@@ -77,7 +77,7 @@ enum
+
+
+ /* A Pointer to a signal handler.  */
+-typedef RETSIGTYPE (*sighandler) ();
++typedef RETSIGTYPE (*sighandler) (int);
+
+ /* msec = milliseconds = 1/1,000 (1*10e-3) second.
+    usec = microseconds = 1/1,000,000 (1*10e-6) second.  */
+--
+2.51.0
diff --git a/pkgs/by-name/ti/time/package.nix b/pkgs/by-name/ti/time/package.nix
index af26954c2c57..7ebd31daf527 100644
--- a/pkgs/by-name/ti/time/package.nix
+++ b/pkgs/by-name/ti/time/package.nix
@@ -18,10 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     # fixes cross-compilation to riscv64-linux
     ./time-1.9-implicit-func-decl-clang.patch
     # fix compilation with gcc15
-    (fetchpatch {
-      url = "https://src.fedoraproject.org/rpms/time/raw/191440912c2e9a63af87802e507ca3ccb923e805/f/time-1.9-Fix-compiling-with-GCC15.patch";
-      hash = "sha256-4Qp3mV8XuCmz518GPtrW52gyaPOb+97RE6FDPKNCyJw=";
-    })
+    ./c23-fix.patch
   ];
 
   meta = {
