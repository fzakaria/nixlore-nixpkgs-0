From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsMusl.groff: fix build
Date: Sun, 11 Jan 2026 15:41:14 +0000
Message-ID: <479061.patch.34dfc1e326d8@nixpkgs.nixlore.dev>
In-Reply-To: <479061@nixpkgs.nixlore.dev>
References: <479061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479061/commits/34dfc1e326d847b54f99ca38cb0210e20088673d
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fix-underspecified-getenv-prototype.patch | 24 +++++++++++++++++++
 pkgs/by-name/gr/groff/package.nix             |  6 +++++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/gr/groff/fix-underspecified-getenv-prototype.patch

diff --git a/pkgs/by-name/gr/groff/fix-underspecified-getenv-prototype.patch b/pkgs/by-name/gr/groff/fix-underspecified-getenv-prototype.patch
new file mode 100644
index 000000000000..663f81f41c93
--- /dev/null
+++ b/pkgs/by-name/gr/groff/fix-underspecified-getenv-prototype.patch
@@ -0,0 +1,24 @@
+commit e49b934b77a76443005f92a737dae7370b50e5f7
+Author: G. Branden Robinson <g.branden.robinson@gmail.com>
+Date:   Tue Jan 23 19:39:03 2024 -0600
+
+    [libgroff]: Fix underspecified getenv() prototype.
+
+    * src/libs/libgroff/getopt.c: Do it.  Seen when building groff on a
+      non-glibc-based system (clang 17 complains).
+
+---
+Link: https://lists.libreplanet.org/archive/html/groff-commit/2024-01/msg00103.html
+diff --git a/src/libs/libgroff/getopt.c b/src/libs/libgroff/getopt.c
+index 6d4ee5b3a..77f8da1ed 100644
+--- a/src/libs/libgroff/getopt.c
++++ b/src/libs/libgroff/getopt.c
+@@ -124,7 +124,7 @@ static struct _getopt_data getopt_data;
+    whose names are inconsistent.  */
+ 
+ #ifndef getenv
+-extern char *getenv ();
++extern char *getenv (const char *);
+ #endif
+ 
+ #endif /* not __GNU_LIBRARY__ */
diff --git a/pkgs/by-name/gr/groff/package.nix b/pkgs/by-name/gr/groff/package.nix
index 4780697cfe5d..ec203ed3902f 100644
--- a/pkgs/by-name/gr/groff/package.nix
+++ b/pkgs/by-name/gr/groff/package.nix
@@ -34,6 +34,12 @@ stdenv.mkDerivation rec {
     hash = "sha256-a5dX9ZK3UYtJAutq9+VFcL3Mujeocf3bLTCuOGNRHBM=";
   };
 
+  patches = [
+    # Backport e49b934 "Fix underspecified `getenv()` prototype." for non-glibc systems with C23
+    # This can be dropped in the next release, when the local getopt implementation in libgroff is removed
+    ./fix-underspecified-getenv-prototype.patch
+  ];
+
   outputs = [
     "out"
     "man"
