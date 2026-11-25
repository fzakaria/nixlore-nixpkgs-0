From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tclPackages.expect_5: backport patches to fix build with Clang 23
Date: Wed, 25 Nov 2026 16:57:43 +0000
Message-ID: <593164.patch.d0ca54177316@nixpkgs.nixlore.dev>
In-Reply-To: <593164@nixpkgs.nixlore.dev>
References: <593164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593164/commits/d0ca54177316179be54412ca3f79d172f7548711
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../backport-darwin-union-wait-fix.patch      | 22 ++++++
 .../backport-tcl-channel-type-fix.patch       | 72 +++++++++++++++++++
 .../by-name/ex/expect_5/package.nix           |  4 ++
 3 files changed, 98 insertions(+)
 create mode 100644 pkgs/development/tcl-modules/by-name/ex/expect_5/backport-darwin-union-wait-fix.patch
 create mode 100644 pkgs/development/tcl-modules/by-name/ex/expect_5/backport-tcl-channel-type-fix.patch

diff --git a/pkgs/development/tcl-modules/by-name/ex/expect_5/backport-darwin-union-wait-fix.patch b/pkgs/development/tcl-modules/by-name/ex/expect_5/backport-darwin-union-wait-fix.patch
new file mode 100644
index 000000000000..ee04d8167c78
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/ex/expect_5/backport-darwin-union-wait-fix.patch
@@ -0,0 +1,22 @@
+diff --git a/configure.in b/configure.in
+index ac003f2abd..6b4b077106 100644
+--- a/configure.in
++++ b/configure.in
+@@ -432,6 +432,17 @@
+ 	])
+ fi
+ 
++AC_MSG_CHECKING([if on Darwin])
++if test "x`(uname -s) 2>/dev/null`" = xDarwin; then
++  AC_MSG_RESULT(yes)
++  AC_DEFINE(HAVE_DARWIN, 1, [Operating system])
++  AC_DEFINE(NO_UNION_WAIT)
++  darwin=1
++else
++  AC_MSG_RESULT(no)
++  darwin=0
++fi
++
+ ######################################################################
+ #
+ # Look for various header files
diff --git a/pkgs/development/tcl-modules/by-name/ex/expect_5/backport-tcl-channel-type-fix.patch b/pkgs/development/tcl-modules/by-name/ex/expect_5/backport-tcl-channel-type-fix.patch
new file mode 100644
index 000000000000..6d77352bc089
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/ex/expect_5/backport-tcl-channel-type-fix.patch
@@ -0,0 +1,72 @@
+diff --git a/exp_chan.c b/exp_chan.c
+index 79f486ce2e..cf0833cced 100644
+--- a/exp_chan.c
++++ b/exp_chan.c
+@@ -42,6 +42,8 @@ static int		ExpBlockModeProc _ANSI_ARGS_((ClientData instanceData,
+ 			    int mode));
+ static int		ExpCloseProc _ANSI_ARGS_((ClientData instanceData,
+ 			    Tcl_Interp *interp));
++static int		ExpClose2Proc _ANSI_ARGS_((ClientData instanceData,
++			    Tcl_Interp *interp, int whatever));
+ static int		ExpInputProc _ANSI_ARGS_((ClientData instanceData,
+ 		            char *buf, int toRead, int *errorCode));
+ static int		ExpOutputProc _ANSI_ARGS_((
+@@ -58,16 +60,26 @@ static int		ExpGetHandleProc _ANSI_ARGS_((ClientData instanceData,
+ 
+ Tcl_ChannelType expChannelType = {
+     "exp",				/* Type name. */
+-    ExpBlockModeProc,			/* Set blocking/nonblocking mode.*/
+-    ExpCloseProc,			/* Close proc. */
++    (Tcl_ChannelTypeVersion)TCL_CHANNEL_VERSION_5,	/* Version. */
++    #if TCL_MAJOR_VERSION < 9
++    ExpCloseProc,			 /* Close proc. */
++#else
++    NULL,
++#endif
+     ExpInputProc,			/* Input proc. */
+     ExpOutputProc,			/* Output proc. */
+-    NULL,				/* Seek proc. */
+-    NULL,				/* Set option proc. */
+-    NULL,				/* Get option proc. */
++    NULL,				/* Seek. */
++    NULL,
++    NULL,
+     ExpWatchProc,			/* Initialize notifier. */
+     ExpGetHandleProc,			/* Get OS handles out of channel. */
+-    NULL,				/* Close2 proc */
++    ExpClose2Proc,			 /* Close proc. */
++    ExpBlockModeProc,			/* Set blocking/nonblocking mode.*/
++    NULL, /* FlushProc. Must be NULL as per Tcl docs */
++    NULL, /* HandlerProc. Only valid for stacked channels */
++    NULL, /* WideSeekProc. */
++    NULL, /* ThreadActionProc. */
++    NULL, /* TruncateProc. */
+ };
+ 
+ typedef struct ThreadSpecificData {
+@@ -364,6 +376,25 @@ ExpCloseProc(instanceData, interp)
+     }
+     return 0;
+ }
++/*ARGSUSED*/
++static int
++ExpClose2Proc(
++    ClientData instanceData,	/* Exp state. */
++    Tcl_Interp *interp,		/* For error reporting - unused. */
++    int flags)			/* 0 or TCL_CLOSE_READ or TCL_CLOSE_WRITE */
++{
++    /*
++     * Ignore calls that have either TCL_CLOSE_READ or TCL_CLOSE_WRITE set.
++     * Important as otherwise Tcl will call this procedure twice, once with
++     * one of those set and then again with flags=0 for the final close.
++     * EINVAL is code required to be returned to Tcl for channels that do
++     * not support half closes.
++     */
++    if ((flags & (TCL_CLOSE_READ | TCL_CLOSE_WRITE)) != 0) {
++	return EINVAL;
++    }
++    return ExpCloseProc(instanceData, interp);
++}
+ 
+ /*
+  *----------------------------------------------------------------------
diff --git a/pkgs/development/tcl-modules/by-name/ex/expect_5/package.nix b/pkgs/development/tcl-modules/by-name/ex/expect_5/package.nix
index 14c2d259a0b2..0a0911e6a730 100644
--- a/pkgs/development/tcl-modules/by-name/ex/expect_5/package.nix
+++ b/pkgs/development/tcl-modules/by-name/ex/expect_5/package.nix
@@ -39,6 +39,10 @@ tcl.mkTclDerivation (finalAttrs: {
     ./fix-darwin-bsd-clang16.patch
     # Remove some code which causes it to link against a file that does not exist at build time on native FreeBSD
     ./freebsd-unversioned.patch
+    # Backport of Darwin fixes from https://github.com/tcltk-depot/expect/pull/2.
+    ./backport-darwin-union-wait-fix.patch
+    # Fixes an incompatible pointer type error with Clang 22. The Tcl_ChannelType change was backported from Expect 6.
+    ./backport-tcl-channel-type-fix.patch
   ];
 
   postPatch = ''
