From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] expect: fix cygwin build
Date: Tue, 30 Sep 2025 16:24:23 +0000
Message-ID: <447520.patch.8ecc1463aa81@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/8ecc1463aa817963812e7ea661dca0e0ad02bf7a
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ex/expect/fix-cygwin-build.patch      | 15 +++++++++++++++
 .../tcl-modules/by-name/ex/expect/package.nix     |  3 ++-
 2 files changed, 17 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/tcl-modules/by-name/ex/expect/fix-cygwin-build.patch

diff --git a/pkgs/development/tcl-modules/by-name/ex/expect/fix-cygwin-build.patch b/pkgs/development/tcl-modules/by-name/ex/expect/fix-cygwin-build.patch
new file mode 100644
index 000000000000..018d22cef989
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/ex/expect/fix-cygwin-build.patch
@@ -0,0 +1,15 @@
+diff --git a/exp_win.c b/exp_win.c
+index 9ffad9f..b46d024 100644
+--- a/exp_win.c
++++ b/exp_win.c
+@@ -39,8 +39,8 @@ conflicts with sys/ioctl.h
+ /* Sigh.  On AIX 2.3, termios.h exists but does not define TIOCGWINSZ */
+ /* Instead, it has to come from ioctl.h.  However, As I said above, this */
+ /* can't be cavalierly included on all machines, even when it exists. */
+-/* Darwin also has termios.h, but it requires ioctl.h for `ioctl`. */
+-#if defined(HAVE_TERMIOS) && (defined(__APPLE__) || !defined(HAVE_TIOCGWINSZ_IN_TERMIOS_H))
++/* Darwin and Cygwin also have termios.h, but require ioctl.h for `ioctl`. */
++#if defined(HAVE_TERMIOS) && (defined(__APPLE__) || defined(__CYGWIN__) || !defined(HAVE_TIOCGWINSZ_IN_TERMIOS_H))
+ #  include <sys/ioctl.h>
+ #endif
+ 
diff --git a/pkgs/development/tcl-modules/by-name/ex/expect/package.nix b/pkgs/development/tcl-modules/by-name/ex/expect/package.nix
index a30305b890b7..6e614b0dc841 100644
--- a/pkgs/development/tcl-modules/by-name/ex/expect/package.nix
+++ b/pkgs/development/tcl-modules/by-name/ex/expect/package.nix
@@ -38,7 +38,8 @@ tcl.mkTclDerivation rec {
     ./fix-darwin-bsd-clang16.patch
     # Remove some code which causes it to link against a file that does not exist at build time on native FreeBSD
     ./freebsd-unversioned.patch
-  ];
+  ]
+  ++ lib.optional stdenv.hostPlatform.isCygwin ./fix-cygwin-build.patch;
 
   postPatch = ''
     sed -i "s,/bin/stty,$(type -p stty),g" configure.in
