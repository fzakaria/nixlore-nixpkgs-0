From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tecoc: fix build with gcc15
Date: Thu, 23 Apr 2026 23:51:30 +0000
Message-ID: <512945.patch.b1a13cc8a40e@nixpkgs.nixlore.dev>
In-Reply-To: <512945@nixpkgs.nixlore.dev>
References: <512945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512945/commits/b1a13cc8a40e764ba11c0638ebe783938ef6fdef
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tecoc/fix-gcc15.patch | 101 ++++++++++++++++++++++++++
 pkgs/by-name/te/tecoc/package.nix     |   4 +
 2 files changed, 105 insertions(+)
 create mode 100644 pkgs/by-name/te/tecoc/fix-gcc15.patch

diff --git a/pkgs/by-name/te/tecoc/fix-gcc15.patch b/pkgs/by-name/te/tecoc/fix-gcc15.patch
new file mode 100644
index 000000000000..16b61bfa7d75
--- /dev/null
+++ b/pkgs/by-name/te/tecoc/fix-gcc15.patch
@@ -0,0 +1,101 @@
+diff --git a/src/popmac.c b/src/popmac.c
+index 91329da..46ccdea 100644
+--- a/src/popmac.c
++++ b/src/popmac.c
+@@ -38,7 +38,7 @@ DEFAULT PopMac()		/* restore environment after macro exit */
+ 		ZFree((voidptr)QRp->Start);
+ 	    }
+ 	}
+-	ZFree(MSp->QRgstr);
++	ZFree((voidptr)MSp->QRgstr);
+     }
+     --MStTop;
+ #if DEBUGGING
+diff --git a/src/readcs.c b/src/readcs.c
+index 9dd4458..135f240 100644
+--- a/src/readcs.c
++++ b/src/readcs.c
+@@ -488,7 +488,7 @@ VVOID ReadCS()
+ 			}
+ #if CURSES
+ 			if (ScroLn > 0 || skiprefresh)
+-			    dolf(HowFar);
++			    dolf();
+ 			if (ScroLn == 0 || skiprefresh)
+ #endif
+ 			    ZDspCh('*');
+@@ -537,7 +537,7 @@ VVOID ReadCS()
+ 			}
+ #if CURSES
+ 			if (ScroLn > 0 && !skiprefresh)
+-			    dobs(HowFar);
++			    dobs();
+ 			if (ScroLn == 0 || skiprefresh)
+ #endif
+ 			    ZDspCh('*');
+diff --git a/src/tecoc.h b/src/tecoc.h
+index 0debaa7..25a028b 100644
+--- a/src/tecoc.h
++++ b/src/tecoc.h
+@@ -684,7 +684,7 @@ VVOID	ZVrbos();	/* display verbose form of an error message */
+ DEFAULT	ZWrBfr();	/* write line to file */
+ #endif
+ #if CURSES
+-void Scope();
++void Scope(int bot);
+ void centre();
+ void dolf();
+ void dobs();
+diff --git a/src/zlinux.c b/src/zlinux.c
+index c2c120c..62eb0d4 100644
+--- a/src/zlinux.c
++++ b/src/zlinux.c
+@@ -103,7 +103,7 @@ static char tbuf[1024];		/* store TERMCAP entry here */
+ int	tputs();		/* send termcap string to a given function */
+ int	tgetent();		/* load a terminal capability buffer */
+ char 	*tgetstr();		/* get str value of a terminal capability */
+-static int vernum();		/* see bottom of this file */
++static int vernum(char *target);		/* see bottom of this file */
+ static	int SupGotCtC = 0;
+ static glob_t pglob;
+ static int globindex = 0;
+@@ -1479,7 +1479,7 @@ character is received when it is struck, and no echoing is performed.  Save
+ the terminal characteristics so when we exit we can reset them (in ZClnUp)
+ to what they were before we changed them.
+ *****************************************************************************/
+-static VVOID CntrlC()
++static VVOID CntrlC(int sig)
+ {
+     signal(SIGINT, SIG_IGN);
+     SupGotCtC = 0;
+@@ -1497,7 +1497,7 @@ static VVOID CntrlC()
+ /*
+  * sighup - what we do if we get a hang up?
+  */
+-static void sighup()
++static void sighup(int sig)
+ {
+ 	TAbort(EXIT_FAILURE);
+ }
+diff --git a/src/zport.h b/src/zport.h
+index f842ae2..eeb5315 100644
+--- a/src/zport.h
++++ b/src/zport.h
+@@ -192,7 +192,7 @@ just don't use prototypes in GNU C.
+ #if defined(VAX11C) || defined(__TURBOC__) || defined(__POWERC) || defined(ULTRIX)
+ #define USE_PROTOTYPES TRUE
+ #else
+-#define USE_PROTOTYPES FALSE
++#define USE_PROTOTYPES TRUE
+ #endif
+ 
+ /****************************************************************************
+@@ -533,7 +533,7 @@ EXTERN VVOID bcopy();
+ 
+ #elif defined(unix) || defined(AMIGA) || (defined(UNKNOWN) && !defined(__STDC__))
+ 
+-EXTERN VVOID ZCpyBl();
++EXTERN VVOID ZCpyBl(charptr dest, charptr source, SIZE_T len);
+ #define MEMMOVE(dest,source,len) ZCpyBl((dest),(source),(len))
+ 
+ #elif defined(__TURBOC__) || defined(__POWERC)
diff --git a/pkgs/by-name/te/tecoc/package.nix b/pkgs/by-name/te/tecoc/package.nix
index 32545862472b..0f6fe64a7e8f 100644
--- a/pkgs/by-name/te/tecoc/package.nix
+++ b/pkgs/by-name/te/tecoc/package.nix
@@ -17,6 +17,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-KTOGsTtxJh2sneU2VoDNUHcL3m8zt+3rBZTDvK1n02A=";
   };
 
+  patches = [
+    ./fix-gcc15.patch
+  ];
+
   buildInputs = [ ncurses ];
 
   makefile =
