From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] python2: move cpython, mkPythonDerivation into resholve
Date: Sun, 03 May 2026 21:30:28 +0000
Message-ID: <516241.patch.e6871d9800ef@nixpkgs.nixlore.dev>
In-Reply-To: <516241@nixpkgs.nixlore.dev>
References: <516241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516241/commits/e6871d9800efed3395535a879e323b546d96feab
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../2.7/2.5.2-ctypes-util-find_library.patch  |  34 --
 .../cpython/2.7/2.5.2-tkinter-x11.patch       |  27 --
 .../cpython/2.7/2.6.2-ssl-threads.patch       |  13 -
 .../python/cpython/2.7/2.6.5-FD_SETSIZE.patch |  41 --
 .../2.6.5-export-PySignal_SetWakeupFd.patch   |  11 -
 .../cpython/2.7/2.6.5-ncurses-abi6.patch      |  16 -
 .../python/cpython/2.7/2.7.3-dbm.patch        |  27 --
 .../python/cpython/2.7/2.7.3-dylib.patch      |  10 -
 .../2.7/2.7.3-getpath-exe-extension.patch     |  31 --
 .../python/cpython/2.7/2.7.3-no-libm.patch    |  11 -
 .../python/cpython/2.7/atomic_pyc.patch       | 116 -----
 .../python/cpython/2.7/cross-compile.patch    |  32 --
 .../python/cpython/2.7/default.nix            | 430 ------------------
 .../cpython/2.7/deterministic-build.patch     |  36 --
 .../cpython/2.7/find_library-gcc10.patch      |  79 ----
 .../python/cpython/2.7/nix-store-mtime.patch  |  12 -
 .../python/cpython/2.7/no-ldconfig.patch      | 117 -----
 .../python/cpython/2.7/profile-task.patch     |  21 -
 .../2.7/python-2.7-distutils-C++.patch        | 259 -----------
 .../python/cpython/2.7/search-path.patch      |  27 --
 .../2.7/use-correct-tcl-tk-on-darwin.patch    |  48 --
 .../cpython/3.7/no-win64-workaround.patch     |  37 --
 .../python/cpython/docs/2.7-html.nix          |  24 -
 .../python/cpython/docs/2.7-pdf-a4.nix        |  24 -
 .../python/cpython/docs/2.7-pdf-letter.nix    |  24 -
 .../python/cpython/docs/2.7-text.nix          |  24 -
 .../python/cpython/docs/default.nix           |  12 -
 .../interpreters/python/default.nix           |  12 -
 .../python/python-packages-base.nix           |   6 +-
 .../python/python2/mk-python-derivation.nix   | 324 -------------
 .../2.5.2-ctypes-util-find_library.patch      |  34 ++
 .../cpython-2.7/2.5.2-tkinter-x11.patch       |  27 ++
 .../cpython-2.7/2.6.2-ssl-threads.patch       |  13 +
 .../cpython-2.7/2.6.5-FD_SETSIZE.patch        |  41 ++
 .../2.6.5-export-PySignal_SetWakeupFd.patch   |  11 +
 .../cpython-2.7/2.6.5-ncurses-abi6.patch      |  16 +
 .../misc/resholve/cpython-2.7/2.7.3-dbm.patch |  27 ++
 .../resholve/cpython-2.7/2.7.3-dylib.patch    |  10 +
 .../2.7.3-getpath-exe-extension.patch         |  31 ++
 .../resholve/cpython-2.7/2.7.3-no-libm.patch  |  11 +
 .../resholve/cpython-2.7/atomic_pyc.patch     | 116 +++++
 .../resholve/cpython-2.7/cross-compile.patch  |  32 ++
 .../misc/resholve/cpython-2.7/default.nix     | 430 ++++++++++++++++++
 .../cpython-2.7/deterministic-build.patch     |  36 ++
 .../cpython-2.7/find_library-gcc10.patch      |  79 ++++
 .../cpython-2.7/nix-store-mtime.patch         |  12 +
 .../resholve/cpython-2.7/no-ldconfig.patch    | 117 +++++
 .../cpython-2.7/no-win64-workaround.patch     |  37 ++
 .../resholve/cpython-2.7/profile-task.patch   |  21 +
 .../python-2.7-distutils-C++.patch            | 259 +++++++++++
 .../resholve/cpython-2.7/search-path.patch    |  27 ++
 .../use-correct-tcl-tk-on-darwin.patch        |  48 ++
 .../resholve/python2/mk-python-derivation.nix | 324 +++++++++++++
 .../misc/resholve/python27-docs/2.7-html.nix  |  24 +
 .../resholve/python27-docs/2.7-pdf-a4.nix     |  24 +
 .../resholve/python27-docs/2.7-pdf-letter.nix |  24 +
 .../misc/resholve/python27-docs/2.7-text.nix  |  24 +
 pkgs/development/misc/resholve/python27.nix   |  26 +-
 58 files changed, 1885 insertions(+), 1881 deletions(-)
 delete mode 100644 pkgs/development/interpreters/python/cpython/2.7/2.5.2-ctypes-util-find_library.patch
 delete mode 100644 pkgs/development/interpreters/python/cpython/2.7/2.5.2-tkinter-x11.patch
 delete mode 100644 pkgs/development/interpreters/python/cpython/2.7/2.6.2-ssl-threads.patch
 delete mode 100644 pkgs/development/interpreters/python/cpython/2.7/2.6.5-FD_SETSIZE.patch
 delete mode 100644 pkgs/development/interpreters/python/cpython/2.7/2.6.5-export-PySignal_SetWakeupFd.patch
 delete mode 100644 pkgs/development/interpreters/python/cpython/2.7/2.6.5-ncurses-abi6.patch
 delete mode 100644 pkgs/development/interpreters/python/cpython/2.7/2.7.3-dbm.patch
 delete mode 100644 pkgs/development/interpreters/python/cpython/2.7/2.7.3-dylib.patch
 delete mode 100644 pkgs/development/interpreters/python/cpython/2.7/2.7.3-getpath-exe-extension.patch
 delete mode 100644 pkgs/development/interpreters/python/cpython/2.7/2.7.3-no-libm.patch
 delete mode 100644 pkgs/development/interpreters/python/cpython/2.7/atomic_pyc.patch
 delete mode 100644 pkgs/development/interpreters/python/cpython/2.7/cross-compile.patch
 delete mode 100644 pkgs/development/interpreters/python/cpython/2.7/default.nix
 delete mode 100644 pkgs/development/interpreters/python/cpython/2.7/deterministic-build.patch
 delete mode 100644 pkgs/development/interpreters/python/cpython/2.7/find_library-gcc10.patch
 delete mode 100644 pkgs/development/interpreters/python/cpython/2.7/nix-store-mtime.patch
 delete mode 100644 pkgs/development/interpreters/python/cpython/2.7/no-ldconfig.patch
 delete mode 100644 pkgs/development/interpreters/python/cpython/2.7/profile-task.patch
 delete mode 100644 pkgs/development/interpreters/python/cpython/2.7/python-2.7-distutils-C++.patch
 delete mode 100644 pkgs/development/interpreters/python/cpython/2.7/search-path.patch
 delete mode 100644 pkgs/development/interpreters/python/cpython/2.7/use-correct-tcl-tk-on-darwin.patch
 delete mode 100644 pkgs/development/interpreters/python/cpython/3.7/no-win64-workaround.patch
 delete mode 100644 pkgs/development/interpreters/python/cpython/docs/2.7-html.nix
 delete mode 100644 pkgs/development/interpreters/python/cpython/docs/2.7-pdf-a4.nix
 delete mode 100644 pkgs/development/interpreters/python/cpython/docs/2.7-pdf-letter.nix
 delete mode 100644 pkgs/development/interpreters/python/cpython/docs/2.7-text.nix
 delete mode 100644 pkgs/development/interpreters/python/python2/mk-python-derivation.nix
 create mode 100644 pkgs/development/misc/resholve/cpython-2.7/2.5.2-ctypes-util-find_library.patch
 create mode 100644 pkgs/development/misc/resholve/cpython-2.7/2.5.2-tkinter-x11.patch
 create mode 100644 pkgs/development/misc/resholve/cpython-2.7/2.6.2-ssl-threads.patch
 create mode 100644 pkgs/development/misc/resholve/cpython-2.7/2.6.5-FD_SETSIZE.patch
 create mode 100644 pkgs/development/misc/resholve/cpython-2.7/2.6.5-export-PySignal_SetWakeupFd.patch
 create mode 100644 pkgs/development/misc/resholve/cpython-2.7/2.6.5-ncurses-abi6.patch
 create mode 100644 pkgs/development/misc/resholve/cpython-2.7/2.7.3-dbm.patch
 create mode 100644 pkgs/development/misc/resholve/cpython-2.7/2.7.3-dylib.patch
 create mode 100644 pkgs/development/misc/resholve/cpython-2.7/2.7.3-getpath-exe-extension.patch
 create mode 100644 pkgs/development/misc/resholve/cpython-2.7/2.7.3-no-libm.patch
 create mode 100644 pkgs/development/misc/resholve/cpython-2.7/atomic_pyc.patch
 create mode 100644 pkgs/development/misc/resholve/cpython-2.7/cross-compile.patch
 create mode 100644 pkgs/development/misc/resholve/cpython-2.7/default.nix
 create mode 100644 pkgs/development/misc/resholve/cpython-2.7/deterministic-build.patch
 create mode 100644 pkgs/development/misc/resholve/cpython-2.7/find_library-gcc10.patch
 create mode 100644 pkgs/development/misc/resholve/cpython-2.7/nix-store-mtime.patch
 create mode 100644 pkgs/development/misc/resholve/cpython-2.7/no-ldconfig.patch
 create mode 100644 pkgs/development/misc/resholve/cpython-2.7/no-win64-workaround.patch
 create mode 100644 pkgs/development/misc/resholve/cpython-2.7/profile-task.patch
 create mode 100644 pkgs/development/misc/resholve/cpython-2.7/python-2.7-distutils-C++.patch
 create mode 100644 pkgs/development/misc/resholve/cpython-2.7/search-path.patch
 create mode 100644 pkgs/development/misc/resholve/cpython-2.7/use-correct-tcl-tk-on-darwin.patch
 create mode 100644 pkgs/development/misc/resholve/python2/mk-python-derivation.nix
 create mode 100644 pkgs/development/misc/resholve/python27-docs/2.7-html.nix
 create mode 100644 pkgs/development/misc/resholve/python27-docs/2.7-pdf-a4.nix
 create mode 100644 pkgs/development/misc/resholve/python27-docs/2.7-pdf-letter.nix
 create mode 100644 pkgs/development/misc/resholve/python27-docs/2.7-text.nix

diff --git a/pkgs/development/interpreters/python/cpython/2.7/2.5.2-ctypes-util-find_library.patch b/pkgs/development/interpreters/python/cpython/2.7/2.5.2-ctypes-util-find_library.patch
deleted file mode 100644
index 22bc0f7ced0a..000000000000
--- a/pkgs/development/interpreters/python/cpython/2.7/2.5.2-ctypes-util-find_library.patch
+++ /dev/null
@@ -1,34 +0,0 @@
---- origsrc/Lib/ctypes/util.py	2007-09-14 15:05:26.000000000 -0500
-+++ src/Lib/ctypes/util.py	2008-11-25 17:54:47.319296200 -0600
-@@ -41,6 +41,20 @@
-                 continue
-         return None
- 
-+elif sys.platform == "cygwin":
-+    def find_library(name):
-+        for libdir in ['/usr/lib', '/usr/local/lib']:
-+            for libext in ['lib%s.dll.a' % name, 'lib%s.a' % name]:
-+                implib = os.path.join(libdir, libext)
-+                if not os.path.exists(implib):
-+                    continue
-+                cmd = "dlltool -I " + implib + " 2>/dev/null"
-+                res = os.popen(cmd).read().replace("\n","")
-+                if not res:
-+                    continue
-+                return res
-+        return None
-+
- elif os.name == "posix":
-     # Andreas Degert's find functions, using gcc, /sbin/ldconfig, objdump
-     import re, tempfile, errno
-@@ -157,6 +173,10 @@
-             print cdll.LoadLibrary("libcrypto.dylib")
-             print cdll.LoadLibrary("libSystem.dylib")
-             print cdll.LoadLibrary("System.framework/System")
-+        elif sys.platform == "cygwin":
-+            print cdll.LoadLibrary("cygbz2-1.dll") 
-+            print find_library("crypt")
-+            print cdll.LoadLibrary("cygcrypt-0.dll") 
-         else:
-             print cdll.LoadLibrary("libm.so")
-             print cdll.LoadLibrary("libcrypt.so")
diff --git a/pkgs/development/interpreters/python/cpython/2.7/2.5.2-tkinter-x11.patch b/pkgs/development/interpreters/python/cpython/2.7/2.5.2-tkinter-x11.patch
deleted file mode 100644
index 28b6dafc3f15..000000000000
--- a/pkgs/development/interpreters/python/cpython/2.7/2.5.2-tkinter-x11.patch
+++ /dev/null
@@ -1,27 +0,0 @@
---- origsrc/setup.py	2008-02-04 17:41:02.000000000 -0600
-+++ src/setup.py	2008-07-02 02:11:28.671875000 -0500
-@@ -1277,12 +1279,6 @@
-             include_dirs.append('/usr/X11/include')
-             added_lib_dirs.append('/usr/X11/lib')
- 
--        # If Cygwin, then verify that X is installed before proceeding
--        if host_platform == 'cygwin':
--            x11_inc = find_file('X11/Xlib.h', [], include_dirs)
--            if x11_inc is None:
--                return
--
-         # Check for BLT extension
-         if self.compiler.find_library_file(lib_dirs + added_lib_dirs,
-                                            'BLT8.0'):
-@@ -1300,9 +1296,8 @@
-         if host_platform in ['aix3', 'aix4']:
-             libs.append('ld')
- 
--        # Finally, link with the X11 libraries (not appropriate on cygwin)
--        if host_platform != "cygwin":
--            libs.append('X11')
-+        # Finally, link with the X11 libraries
-+        libs.append('X11')
- 
-         ext = Extension('_tkinter', ['_tkinter.c', 'tkappinit.c'],
-                         define_macros=[('WITH_APPINIT', 1)] + defs,
diff --git a/pkgs/development/interpreters/python/cpython/2.7/2.6.2-ssl-threads.patch b/pkgs/development/interpreters/python/cpython/2.7/2.6.2-ssl-threads.patch
deleted file mode 100644
index bef137efda7b..000000000000
--- a/pkgs/development/interpreters/python/cpython/2.7/2.6.2-ssl-threads.patch
+++ /dev/null
@@ -1,13 +0,0 @@
---- origsrc/Modules/_ssl.c	2009-01-26 10:55:41.000000000 -0600
-+++ src/Modules/_ssl.c	2009-08-20 00:04:59.346816700 -0500
-@@ -15,6 +15,10 @@
- 
- #include "Python.h"
- 
-+#ifdef __CYGWIN__
-+#undef WITH_THREAD
-+#endif
-+
- #ifdef WITH_THREAD
- #include "pythread.h"
- #define PySSL_BEGIN_ALLOW_THREADS { \
diff --git a/pkgs/development/interpreters/python/cpython/2.7/2.6.5-FD_SETSIZE.patch b/pkgs/development/interpreters/python/cpython/2.7/2.6.5-FD_SETSIZE.patch
deleted file mode 100644
index d1dae8c47dc1..000000000000
--- a/pkgs/development/interpreters/python/cpython/2.7/2.6.5-FD_SETSIZE.patch
+++ /dev/null
@@ -1,41 +0,0 @@
---- Python-2.6.5.orig/Modules/selectmodule.c	2012-02-02 22:35:21.835125000 -0500
-+++ Python-2.6.5/Modules/selectmodule.c	2012-02-02 22:41:41.210125000 -0500
-@@ -6,6 +6,21 @@
-    >= 0.
- */
- 
-+/* Windows #defines FD_SETSIZE to 64 if FD_SETSIZE isn't already defined.
-+   64 is too small (too many people have bumped into that limit).
-+   Here we boost it.
-+
-+   Cygwin also defines FD_SETSIZE to 64, so also increase the limit on
-+   Cygwin.  We must do this before sys/types.h is included, which otherwise
-+   sets FD_SETSIZE to the default.
-+
-+   Users who want even more than the boosted limit should #define
-+   FD_SETSIZE higher before this; e.g., via compiler /D switch.
-+*/
-+#if (defined(MS_WINDOWS) || defined(__CYGWIN__)) && !defined(FD_SETSIZE)
-+#define FD_SETSIZE 512
-+#endif
-+
- #include "Python.h"
- #include <structmember.h>
- 
-@@ -16,16 +31,6 @@
- #undef HAVE_BROKEN_POLL
- #endif
- 
--/* Windows #defines FD_SETSIZE to 64 if FD_SETSIZE isn't already defined.
--   64 is too small (too many people have bumped into that limit).
--   Here we boost it.
--   Users who want even more than the boosted limit should #define
--   FD_SETSIZE higher before this; e.g., via compiler /D switch.
--*/
--#if defined(MS_WINDOWS) && !defined(FD_SETSIZE)
--#define FD_SETSIZE 512
--#endif
--
- #if defined(HAVE_POLL_H)
- #include <poll.h>
- #elif defined(HAVE_SYS_POLL_H)
diff --git a/pkgs/development/interpreters/python/cpython/2.7/2.6.5-export-PySignal_SetWakeupFd.patch b/pkgs/development/interpreters/python/cpython/2.7/2.6.5-export-PySignal_SetWakeupFd.patch
deleted file mode 100644
index ea696978236a..000000000000
--- a/pkgs/development/interpreters/python/cpython/2.7/2.6.5-export-PySignal_SetWakeupFd.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- origsrc/Include/pyerrors.h	2008-06-08 23:58:54.000000000 -0500
-+++ src/Include/pyerrors.h	2010-05-12 04:19:31.535297200 -0500
-@@ -232,7 +232,7 @@ PyAPI_FUNC(int) PyErr_CheckSignals(void)
- PyAPI_FUNC(void) PyErr_SetInterrupt(void);
- 
- /* In signalmodule.c */
--int PySignal_SetWakeupFd(int fd);
-+PyAPI_FUNC(int) PySignal_SetWakeupFd(int fd);
- 
- /* Support for adding program text to SyntaxErrors */
- PyAPI_FUNC(void) PyErr_SyntaxLocation(const char *, int);
diff --git a/pkgs/development/interpreters/python/cpython/2.7/2.6.5-ncurses-abi6.patch b/pkgs/development/interpreters/python/cpython/2.7/2.6.5-ncurses-abi6.patch
deleted file mode 100644
index e1cf5ad4bbf9..000000000000
--- a/pkgs/development/interpreters/python/cpython/2.7/2.6.5-ncurses-abi6.patch
+++ /dev/null
@@ -1,16 +0,0 @@
---- origsrc/Include/py_curses.h	2009-09-06 16:23:05.000000000 -0500
-+++ src/Include/py_curses.h	2010-04-14 15:21:23.008971400 -0500
-@@ -17,6 +17,13 @@
- #define NCURSES_OPAQUE 0
- #endif /* __APPLE__ */
- 
-+#ifdef __CYGWIN__
-+/* the following define is necessary for Cygwin; without it, the
-+   Cygwin-supplied ncurses.h sets NCURSES_OPAQUE to 1, and then Python
-+   can't get at the WINDOW flags field. */
-+#define NCURSES_INTERNALS
-+#endif /* __CYGWIN__ */
-+
- #ifdef __FreeBSD__
- /*
- ** On FreeBSD, [n]curses.h and stdlib.h/wchar.h use different guards
diff --git a/pkgs/development/interpreters/python/cpython/2.7/2.7.3-dbm.patch b/pkgs/development/interpreters/python/cpython/2.7/2.7.3-dbm.patch
deleted file mode 100644
index bfaeb37c287d..000000000000
--- a/pkgs/development/interpreters/python/cpython/2.7/2.7.3-dbm.patch
+++ /dev/null
@@ -1,27 +0,0 @@
---- origsrc/setup.py.orig	2012-11-27 10:20:47.442395900 -0500
-+++ src/setup.py	2012-11-27 10:53:15.583020900 -0500
-@@ -1141,7 +1141,7 @@
- 
-         dbm_order = ['gdbm']
-         # The standard Unix dbm module:
--        if host_platform not in ['cygwin']:
-+        if host_platform not in ['win32']:
-             config_args = [arg.strip("'")
-                            for arg in sysconfig.get_config_var("CONFIG_ARGS").split()]
-             dbm_args = [arg for arg in config_args
-@@ -1192,6 +1192,15 @@
-                                     ],
-                                 libraries = gdbm_libs)
-                             break
-+                        if find_file("ndbm.h", inc_dirs, []) is not None:
-+                            print("building dbm using gdbm")
-+                            dbmext = Extension(
-+                                'dbm', ['dbmmodule.c'],
-+                                define_macros=[
-+                                    ('HAVE_NDBM_H', None),
-+                                    ],
-+                                libraries = gdbm_libs)
-+                            break
-                 elif cand == "bdb":
-                     if db_incs is not None:
-                         print "building dbm using bdb"
diff --git a/pkgs/development/interpreters/python/cpython/2.7/2.7.3-dylib.patch b/pkgs/development/interpreters/python/cpython/2.7/2.7.3-dylib.patch
deleted file mode 100644
index 6e1fc8b53e83..000000000000
--- a/pkgs/development/interpreters/python/cpython/2.7/2.7.3-dylib.patch
+++ /dev/null
@@ -1,10 +0,0 @@
---- origsrc/Lib/distutils/unixccompiler.py.orig	2012-11-27 07:44:15.409993500 -0500
-+++ src/Lib/distutils/unixccompiler.py	2012-11-27 08:09:57.801770900 -0500
-@@ -141,6 +141,7 @@
-     static_lib_format = shared_lib_format = dylib_lib_format = "lib%s%s"
-     if sys.platform == "cygwin":
-         exe_extension = ".exe"
-+        dylib_lib_extension = ".dll.a"
- 
-     def preprocess(self, source,
-                    output_file=None, macros=None, include_dirs=None,
diff --git a/pkgs/development/interpreters/python/cpython/2.7/2.7.3-getpath-exe-extension.patch b/pkgs/development/interpreters/python/cpython/2.7/2.7.3-getpath-exe-extension.patch
deleted file mode 100644
index 68f6921ba6aa..000000000000
--- a/pkgs/development/interpreters/python/cpython/2.7/2.7.3-getpath-exe-extension.patch
+++ /dev/null
@@ -1,31 +0,0 @@
---- origsrc/Modules/getpath.c.orig	2012-11-27 12:07:56.098645900 -0500
-+++ src/Modules/getpath.c	2012-11-27 12:10:11.254895900 -0500
-@@ -436,6 +436,28 @@
-                         if (isxfile(progpath))
-                                 break;
- 
-+#ifdef __CYGWIN__
-+                        /*
-+                         * Cygwin automatically removes the ".exe" extension from argv[0]
-+                         * to make programs feel like they are in a more Unix-like
-+                         * environment.  Unfortunately, this can make it problemmatic for
-+                         * Cygwin to distinguish between a directory and an executable with
-+                         * the same name excluding the ".exe" extension.  For example, the
-+                         * Cygwin Python build directory has a "Python" directory and a
-+                         * "python.exe" executable.  This causes isxfile() to erroneously
-+                         * return false.  If isdir() returns true and there is enough space
-+                         * to append the ".exe" extension, then we try again with the
-+                         * extension appended.
-+                         */
-+#define EXE ".exe"
-+                        if (isdir(progpath) && strlen(progpath) + strlen(EXE) <= MAXPATHLEN)
-+                        {
-+                            strcat(progpath, EXE);
-+                            if (isxfile(progpath))
-+                                break;
-+                        }
-+#endif /* __CYGWIN__ */
-+
-                         if (!delim) {
-                                 progpath[0] = '\0';
-                                 break;
diff --git a/pkgs/development/interpreters/python/cpython/2.7/2.7.3-no-libm.patch b/pkgs/development/interpreters/python/cpython/2.7/2.7.3-no-libm.patch
deleted file mode 100644
index 55281db6768f..000000000000
--- a/pkgs/development/interpreters/python/cpython/2.7/2.7.3-no-libm.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- origsrc/setup.py.orig	2012-11-27 09:28:34.051770900 -0500
-+++ src/setup.py	2012-11-27 09:28:47.239270900 -0500
-@@ -470,7 +470,7 @@
- 
-         # Check for MacOS X, which doesn't need libm.a at all
-         math_libs = ['m']
--        if host_platform in ['darwin', 'beos']:
-+        if host_platform in ['darwin', 'beos', 'cygwin']:
-             math_libs = []
- 
-         # XXX Omitted modules: gl, pure, dl, SGI-specific modules
diff --git a/pkgs/development/interpreters/python/cpython/2.7/atomic_pyc.patch b/pkgs/development/interpreters/python/cpython/2.7/atomic_pyc.patch
deleted file mode 100644
index 06d3718d4993..000000000000
--- a/pkgs/development/interpreters/python/cpython/2.7/atomic_pyc.patch
+++ /dev/null
@@ -1,116 +0,0 @@
-diff --git a/Lib/py_compile.py b/Lib/py_compile.py
-index 978da73d74..3559eb95ca 100644
---- a/Lib/py_compile.py
-+++ b/Lib/py_compile.py
-@@ -120,16 +120,27 @@ def compile(file, cfile=None, dfile=None, doraise=False):
-             return
-     if cfile is None:
-         cfile = file + (__debug__ and 'c' or 'o')
--    with open(cfile, 'wb') as fc:
--        fc.write('\0\0\0\0')
--        if "DETERMINISTIC_BUILD" in os.environ:
-+    # Atomically write the pyc/pyo file.  Issue #13146.
-+    # id() is used to generate a pseudo-random filename.
-+    path_tmp = '{}.{}'.format(cfile, id(cfile))
-+    try:
-+        with open(path_tmp, 'wb') as fc:
-             fc.write('\0\0\0\0')
--        else:
--            wr_long(fc, timestamp)
--        marshal.dump(codeobject, fc)
--        fc.flush()
--        fc.seek(0, 0)
--        fc.write(MAGIC)
-+            if "DETERMINISTIC_BUILD" in os.environ:
-+                fc.write('\0\0\0\0')
-+            else:
-+                wr_long(fc, timestamp)
-+            marshal.dump(codeobject, fc)
-+            fc.flush()
-+            fc.seek(0, 0)
-+            fc.write(MAGIC)
-+        os.rename(path_tmp, cfile)
-+    except OSError:
-+        try:
-+            os.unlink(path_tmp)
-+        except OSError:
-+            pass
-+        raise
- 
- def main(args=None):
-     """Compile several source files.
-diff --git a/Python/import.c b/Python/import.c
-index 1e31d79279..f78a1efcf0 100644
---- a/Python/import.c
-+++ b/Python/import.c
-@@ -951,6 +951,8 @@ static void
- write_compiled_module(PyCodeObject *co, char *cpathname, struct stat *srcstat, time_t mtime)
- {
-     FILE *fp;
-+    size_t cpathname_len;
-+    char *cpathname_tmp;
- #ifdef MS_WINDOWS   /* since Windows uses different permissions  */
-     mode_t mode = srcstat->st_mode & ~S_IEXEC;
-     /* Issue #6074: We ensure user write access, so we can delete it later
-@@ -963,11 +965,28 @@ write_compiled_module(PyCodeObject *co, char *cpathname, struct stat *srcstat, t
-     mode_t mode = srcstat->st_mode & ~S_IXUSR & ~S_IXGRP & ~S_IXOTH;
- #endif
- 
-+#ifdef MS_WINDOWS
-     fp = open_exclusive(cpathname, mode);
-+#else
-+    /* Under POSIX, we first write to a tmp file and then take advantage
-+       of atomic renaming. */
-+    cpathname_len = strlen(cpathname);
-+    cpathname_tmp = PyMem_MALLOC(cpathname_len + 5);
-+    if (cpathname_tmp == NULL) {
-+        PyErr_Clear();
-+        return;
-+    }
-+    memcpy(cpathname_tmp, cpathname, cpathname_len);
-+    memcpy(cpathname_tmp + cpathname_len, ".tmp", 5);
-+    fp = open_exclusive(cpathname_tmp, mode);
-+#endif
-     if (fp == NULL) {
-         if (Py_VerboseFlag)
-             PySys_WriteStderr(
-                 "# can't create %s\n", cpathname);
-+#ifndef MS_WINDOWS
-+        PyMem_FREE(cpathname_tmp);
-+#endif
-         return;
-     }
-     PyMarshal_WriteLongToFile(pyc_magic, fp, Py_MARSHAL_VERSION);
-@@ -979,7 +998,12 @@ write_compiled_module(PyCodeObject *co, char *cpathname, struct stat *srcstat, t
-             PySys_WriteStderr("# can't write %s\n", cpathname);
-         /* Don't keep partial file */
-         fclose(fp);
-+#ifdef MS_WINDOWS
-         (void) unlink(cpathname);
-+#else
-+        (void) unlink(cpathname_tmp);
-+        PyMem_FREE(cpathname_tmp);
-+#endif
-         return;
-     }
-     /* Now write the true mtime (as a 32-bit field) */
-@@ -989,6 +1013,19 @@ write_compiled_module(PyCodeObject *co, char *cpathname, struct stat *srcstat, t
-         PyMarshal_WriteLongToFile((long)mtime, fp, Py_MARSHAL_VERSION);
-         fflush(fp);
-     }
-+    /* Under POSIX, do an atomic rename */
-+#ifndef MS_WINDOWS
-+    if (rename(cpathname_tmp, cpathname)) {
-+        if (Py_VerboseFlag)
-+            PySys_WriteStderr("# can't write %s\n", cpathname);
-+        /* Don't keep tmp file */
-+        fclose(fp);
-+        (void) unlink(cpathname_tmp);
-+        PyMem_FREE(cpathname_tmp);
-+        return;
-+    }
-+    PyMem_FREE(cpathname_tmp);
-+#endif
-     fclose(fp);
-     if (Py_VerboseFlag)
-         PySys_WriteStderr("# wrote %s\n", cpathname);
diff --git a/pkgs/development/interpreters/python/cpython/2.7/cross-compile.patch b/pkgs/development/interpreters/python/cpython/2.7/cross-compile.patch
deleted file mode 100644
index c83b56437a49..000000000000
--- a/pkgs/development/interpreters/python/cpython/2.7/cross-compile.patch
+++ /dev/null
@@ -1,32 +0,0 @@
---- ./setup.py.orig	2018-04-29 15:47:33.000000000 -0700
-+++ ./setup.py	2018-11-11 09:41:58.097682221 -0800
-@@ -458,8 +458,6 @@
-         if not cross_compiling:
-             add_dir_to_list(self.compiler.library_dirs, '/usr/local/lib')
-             add_dir_to_list(self.compiler.include_dirs, '/usr/local/include')
--        if cross_compiling:
--            self.add_gcc_paths()
-         self.add_multiarch_paths()
- 
-         # Add paths specified in the environment variables LDFLAGS and
-@@ -517,7 +515,10 @@
-         # be assumed that no additional -I,-L directives are needed.
-         inc_dirs = self.compiler.include_dirs[:]
-         lib_dirs = self.compiler.library_dirs[:]
--        if not cross_compiling:
-+        if cross_compiling:
-+            inc_dirs = []
-+            lib_dirs = []
-+        else:
-             for d in (
-                 '/usr/include',
-                 ):
-@@ -582,6 +584,8 @@ class PyBuildExt(build_ext):
-         # Some modules that are normally always on:
-         #exts.append( Extension('_weakref', ['_weakref.c']) )
- 
-+        self.compiler.library_dirs = lib_dirs + [ '.' ]
-+
-         # array objects
-         exts.append( Extension('array', ['arraymodule.c']) )
- 
diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
deleted file mode 100644
index 9f3d064ceeb1..000000000000
--- a/pkgs/development/interpreters/python/cpython/2.7/default.nix
+++ /dev/null
@@ -1,430 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  bzip2,
-  expat,
-  libffi,
-  gdbm,
-  db,
-  ncurses,
-  openssl,
-  readline,
-  sqlite,
-  tcl ? null,
-  tk ? null,
-  tclPackages,
-  libx11 ? null,
-  x11Support ? false,
-  zlib,
-  self,
-  coreutils,
-  autoreconfHook,
-  python-setup-hook,
-  # Some proprietary libs assume UCS2 unicode, especially on darwin :(
-  ucsEncoding ? 4,
-  # For the Python package set
-  packageOverrides ? (self: super: { }),
-  pkgsBuildBuild,
-  pkgsBuildHost,
-  pkgsBuildTarget,
-  pkgsHostHost,
-  pkgsTargetTarget,
-  sourceVersion,
-  hash,
-  passthruFun,
-  static ? stdenv.hostPlatform.isStatic,
-  stripBytecode ? reproducibleBuild,
-  rebuildBytecode ? true,
-  reproducibleBuild ? false,
-  enableOptimizations ? false,
-  strip2to3 ? false,
-  stripConfig ? false,
-  stripIdlelib ? false,
-  stripTests ? false,
-  pythonAttr ? "python${sourceVersion.major}${sourceVersion.minor}",
-}:
-
-assert x11Support -> tcl != null && tk != null && libx11 != null;
-
-assert lib.assertMsg (enableOptimizations -> (!stdenv.cc.isClang))
-  "Optimizations with clang are not supported. configure: error: llvm-profdata is required for a --enable-optimizations build but could not be found.";
-
-assert lib.assertMsg (
-  reproducibleBuild -> stripBytecode
-) "Deterministic builds require stripping bytecode.";
-
-assert lib.assertMsg (
-  reproducibleBuild -> (!enableOptimizations)
-) "Deterministic builds are not achieved when optimizations are enabled.";
-
-assert lib.assertMsg (
-  reproducibleBuild -> (!rebuildBytecode)
-) "Deterministic builds are not achieved when (default unoptimized) bytecode is created.";
-
-let
-  buildPackages = pkgsBuildHost;
-  inherit (passthru) pythonOnBuildForHost;
-
-  pythonOnBuildForHostInterpreter =
-    if stdenv.hostPlatform == stdenv.buildPlatform then
-      "$out/bin/python"
-    else
-      pythonOnBuildForHost.interpreter;
-
-  passthru =
-    passthruFun rec {
-      inherit self sourceVersion packageOverrides;
-      implementation = "cpython";
-      libPrefix = "python${pythonVersion}";
-      executable = libPrefix;
-      pythonVersion = with sourceVersion; "${major}.${minor}";
-      sitePackages = "lib/${libPrefix}/site-packages";
-      inherit hasDistutilsCxxPatch pythonAttr;
-      pythonOnBuildForBuild = pkgsBuildBuild.${pythonAttr};
-      pythonOnBuildForHost = pkgsBuildHost.${pythonAttr};
-      pythonOnBuildForTarget = pkgsBuildTarget.${pythonAttr};
-      pythonOnHostForHost = pkgsHostHost.${pythonAttr};
-      pythonOnTargetForTarget = pkgsTargetTarget.${pythonAttr} or { };
-      pythonABITags = [
-        "none"
-        "cp${sourceVersion.major}${sourceVersion.minor}"
-      ];
-    }
-    // {
-      inherit ucsEncoding;
-    };
-
-  version = with sourceVersion; "${major}.${minor}.${patch}${suffix}";
-
-  # ActiveState is a fork of cpython that includes fixes for security
-  # issues after its EOL
-  src = fetchFromGitHub {
-    owner = "ActiveState";
-    repo = "cpython";
-    rev = "v${version}";
-    inherit hash;
-  };
-
-  hasDistutilsCxxPatch = !(stdenv.cc.isGNU or false);
-  patches = [
-    # Look in C_INCLUDE_PATH and LIBRARY_PATH for stuff.
-    ./search-path.patch
-
-    # Python recompiles a Python if the mtime stored *in* the
-    # pyc/pyo file differs from the mtime of the source file.  This
-    # doesn't work in Nix because Nix changes the mtime of files in
-    # the Nix store to 1.  So treat that as a special case.
-    ./nix-store-mtime.patch
-
-    # patch python to put zero timestamp into pyc
-    # if DETERMINISTIC_BUILD env var is set
-    ./deterministic-build.patch
-
-    # Fix python bug #27177 (https://bugs.python.org/issue27177)
-    # The issue is that `match.group` only recognizes python integers
-    # instead of everything that has `__index__`.
-    # This bug was fixed upstream, but not backported to 2.7
-    (fetchpatch {
-      name = "re_match_index.patch";
-      url = "https://bugs.python.org/file43084/re_match_index.patch";
-      sha256 = "0l9rw6r5r90iybdkp3hhl2pf0h0s1izc68h5d3ywrm92pq32wz57";
-    })
-
-    # Fix race-condition during pyc creation. Has a slight backwards
-    # incompatible effect: pyc symlinks will now be overridden
-    # (https://bugs.python.org/issue17222). Included in python >= 3.4,
-    # backported in debian since 2013.
-    # https://bugs.python.org/issue13146
-    ./atomic_pyc.patch
-
-    # Backport from CPython 3.8 of a good list of tests to run for PGO.
-    ./profile-task.patch
-
-    # The workaround is for unittests on Win64, which we don't support.
-    # It does break aarch64-darwin, which we do support. See:
-    # * https://bugs.python.org/issue35523
-    # * https://github.com/python/cpython/commit/e6b247c8e524
-    ../3.7/no-win64-workaround.patch
-
-    # fix openssl detection by reverting irrelevant change for us, to enable hashlib which is required by pip
-    (fetchpatch {
-      url = "https://github.com/ActiveState/cpython/pull/35/commits/20ea5b46aaf1e7bdf9d6905ba8bece2cc73b05b0.patch";
-      revert = true;
-      hash = "sha256-Lp5fGlcfJJ6p6vKmcLckJiAA2AZz4prjFE0aMEJxotw=";
-    })
-  ]
-  ++ lib.optionals (x11Support && stdenv.hostPlatform.isDarwin) [
-    ./use-correct-tcl-tk-on-darwin.patch
-
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-
-    # Disable the use of ldconfig in ctypes.util.find_library (since
-    # ldconfig doesn't work on NixOS), and don't use
-    # ctypes.util.find_library during the loading of the uuid module
-    # (since it will do a futile invocation of gcc (!) to find
-    # libuuid, slowing down program startup a lot).
-    ./no-ldconfig.patch
-
-    # Fix ctypes.util.find_library with gcc10.
-    ./find_library-gcc10.patch
-
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isCygwin [
-    ./2.5.2-ctypes-util-find_library.patch
-    ./2.5.2-tkinter-x11.patch
-    ./2.6.2-ssl-threads.patch
-    ./2.6.5-export-PySignal_SetWakeupFd.patch
-    ./2.6.5-FD_SETSIZE.patch
-    ./2.6.5-ncurses-abi6.patch
-    ./2.7.3-dbm.patch
-    ./2.7.3-dylib.patch
-    ./2.7.3-getpath-exe-extension.patch
-    ./2.7.3-no-libm.patch
-  ]
-  ++ lib.optionals hasDistutilsCxxPatch [
-
-    # Patch from http://bugs.python.org/issue1222585 adapted to work with
-    # `patch -p1' and with a last hunk removed
-    # Upstream distutils is calling C compiler to compile C++ code, which
-    # only works for GCC and Apple Clang. This makes distutils to call C++
-    # compiler when needed.
-    ./python-2.7-distutils-C++.patch
-  ]
-  ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
-    ./cross-compile.patch
-  ];
-
-  preConfigure = ''
-    # Purity.
-    for i in /usr /sw /opt /pkg; do
-      substituteInPlace ./setup.py --replace $i /no-such-path
-    done
-  ''
-  + lib.optionalString (stdenv ? cc && stdenv.cc.libc != null) ''
-    for i in Lib/plat-*/regen; do
-      substituteInPlace $i --replace /usr/include/ ${stdenv.cc.libc}/include/
-    done
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace configure --replace '`/usr/bin/arch`' '"i386"'
-    substituteInPlace Lib/multiprocessing/__init__.py \
-      --replace 'os.popen(comm)' 'os.popen("${coreutils}/bin/nproc")'
-  '';
-
-  configureFlags =
-    lib.optionals enableOptimizations [
-      "--enable-optimizations"
-    ]
-    ++ lib.optionals (!static) [
-      "--enable-shared"
-    ]
-    ++ [
-      "--with-threads"
-      "--with-system-ffi"
-      "--with-system-expat"
-      "--enable-unicode=ucs${toString ucsEncoding}"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isCygwin [
-      "ac_cv_func_bind_textdomain_codeset=yes"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      "--disable-toolbox-glue"
-    ]
-    ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
-      "PYTHON_FOR_BUILD=${lib.getBin buildPackages.python27}/bin/python"
-      "ac_cv_buggy_getaddrinfo=no"
-      # Assume little-endian IEEE 754 floating point when cross compiling
-      "ac_cv_little_endian_double=yes"
-      "ac_cv_big_endian_double=no"
-      "ac_cv_mixed_endian_double=no"
-      "ac_cv_x87_double_rounding=yes"
-      "ac_cv_tanh_preserves_zero_sign=yes"
-      # Generally assume that things are present and work
-      "ac_cv_posix_semaphores_enabled=yes"
-      "ac_cv_broken_sem_getvalue=no"
-      "ac_cv_wchar_t_signed=yes"
-      "ac_cv_rshift_extends_sign=yes"
-      "ac_cv_broken_nice=no"
-      "ac_cv_broken_poll=no"
-      "ac_cv_working_tzset=yes"
-      "ac_cv_have_long_long_format=yes"
-      "ac_cv_have_size_t_format=yes"
-      "ac_cv_computed_gotos=yes"
-      "ac_cv_file__dev_ptmx=yes"
-      "ac_cv_file__dev_ptc=yes"
-    ]
-    # Never even try to use lchmod on linux,
-    # don't rely on detecting glibc-isms.
-    ++ lib.optional stdenv.hostPlatform.isLinux "ac_cv_func_lchmod=no"
-    ++ lib.optional static "LDFLAGS=-static";
-
-  strictDeps = true;
-  buildInputs =
-    lib.optional (stdenv ? cc && stdenv.cc.libc != null) stdenv.cc.libc
-    ++ [
-      bzip2
-      openssl
-      zlib
-      libffi
-      expat
-      db
-      gdbm
-      ncurses
-      sqlite
-      readline
-    ]
-    ++ lib.optionals x11Support [
-      tcl
-      tk
-      libx11
-    ];
-  nativeBuildInputs = [
-    autoreconfHook
-  ]
-  ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
-    buildPackages.stdenv.cc
-    buildPackages.python27
-  ];
-
-  mkPaths = paths: {
-    C_INCLUDE_PATH = lib.makeSearchPathOutput "dev" "include" paths;
-    LIBRARY_PATH = lib.makeLibraryPath paths;
-  };
-
-  # Python 2.7 needs this
-  crossCompileEnv = lib.optionalAttrs (stdenv.hostPlatform != stdenv.buildPlatform) {
-    env._PYTHON_HOST_PLATFORM = stdenv.hostPlatform.config;
-  };
-
-  # Build the basic Python interpreter without modules that have
-  # external dependencies.
-
-in
-with passthru;
-stdenv.mkDerivation (
-  {
-    pname = "python";
-    inherit version;
-
-    inherit
-      src
-      patches
-      buildInputs
-      nativeBuildInputs
-      preConfigure
-      configureFlags
-      ;
-
-    env = {
-      LDFLAGS = lib.optionalString (!stdenv.hostPlatform.isDarwin) "-lgcc_s";
-      inherit (mkPaths buildInputs) C_INCLUDE_PATH LIBRARY_PATH;
-      NIX_CFLAGS_COMPILE =
-        lib.optionalString (stdenv.targetPlatform.system == "x86_64-darwin") "-msse2"
-        + lib.optionalString stdenv.hostPlatform.isMusl " -DTHREAD_STACK_SIZE=0x100000"
-        + " -std=gnu17";
-      DETERMINISTIC_BUILD = 1;
-    };
-
-    setupHook = python-setup-hook sitePackages;
-
-    postPatch = lib.optionalString (x11Support && ((tclPackages.tix or null) != null)) ''
-      substituteInPlace "Lib/lib-tk/Tix.py" --replace "os.environ.get('TIX_LIBRARY')" "os.environ.get('TIX_LIBRARY') or '${tclPackages.tix}/lib'"
-    '';
-
-    postInstall = ''
-      # needed for some packages, especially packages that backport
-      # functionality to 2.x from 3.x
-      for item in $out/lib/${libPrefix}/test/*; do
-        if [[ "$item" != */test_support.py*
-           && "$item" != */test/support
-           && "$item" != */test/regrtest.py* ]]; then
-          rm -rf "$item"
-        else
-          echo $item
-        fi
-      done
-      touch $out/lib/${libPrefix}/test/__init__.py
-      ln -s $out/lib/${libPrefix}/pdb.py $out/bin/pdb
-      ln -s $out/lib/${libPrefix}/pdb.py $out/bin/pdb${sourceVersion.major}.${sourceVersion.minor}
-      ln -s $out/share/man/man1/{python2.7.1.gz,python.1.gz}
-
-      rm "$out"/lib/python*/plat-*/regen # refers to glibc.dev
-
-      # Determinism: Windows installers were not deterministic.
-      # We're also not interested in building Windows installers.
-      find "$out" -name 'wininst*.exe' | xargs -r rm -f
-    ''
-    + lib.optionalString stripBytecode ''
-      # Determinism: deterministic bytecode
-      # First we delete all old bytecode.
-      find $out -name "*.pyc" -delete
-    ''
-    + lib.optionalString rebuildBytecode ''
-      # We build 3 levels of optimized bytecode. Note the default level, without optimizations,
-      # is not reproducible yet. https://bugs.python.org/issue29708
-      # Not creating bytecode will result in a large performance loss however, so we do build it.
-      find $out -name "*.py" | ${pythonOnBuildForHostInterpreter} -m compileall -q -f -x "lib2to3" -i -
-      find $out -name "*.py" | ${pythonOnBuildForHostInterpreter} -O  -m compileall -q -f -x "lib2to3" -i -
-      find $out -name "*.py" | ${pythonOnBuildForHostInterpreter} -OO -m compileall -q -f -x "lib2to3" -i -
-    ''
-    + lib.optionalString stdenv.hostPlatform.isCygwin ''
-      cp libpython2.7.dll.a $out/lib
-    '';
-
-    inherit passthru;
-
-    postFixup = ''
-      # Include a sitecustomize.py file. Note it causes an error when it's in postInstall with 2.7.
-      cp ${../../sitecustomize.py} $out/${sitePackages}/sitecustomize.py
-    ''
-    + lib.optionalString strip2to3 ''
-      rm -R $out/bin/2to3 $out/lib/python*/lib2to3
-    ''
-    + lib.optionalString stripConfig ''
-      rm -R $out/bin/python*-config $out/lib/python*/config*
-    ''
-    + lib.optionalString stripIdlelib ''
-      # Strip IDLE
-      rm -R $out/bin/idle* $out/lib/python*/idlelib
-    ''
-    + lib.optionalString stripTests ''
-      # Strip tests
-      rm -R $out/lib/python*/test $out/lib/python*/**/test{,s}
-    '';
-
-    enableParallelBuilding = true;
-
-    doCheck = false; # expensive, and fails
-
-    __structuredAttrs = true;
-
-    meta = {
-      homepage = "http://python.org";
-      description = "High-level dynamically-typed programming language";
-      longDescription = ''
-        Python is a remarkably powerful dynamic programming language that
-        is used in a wide variety of application domains. Some of its key
-        distinguishing features include: clear, readable syntax; strong
-        introspection capabilities; intuitive object orientation; natural
-        expression of procedural code; full modularity, supporting
-        hierarchical packages; exception-based error handling; and very
-        high level dynamic data types.
-      '';
-      license = lib.licenses.psfl;
-      platforms = lib.platforms.all;
-      knownVulnerabilities = [
-        "Python 2.7 has reached its end of life after 2020-01-01. See https://www.python.org/doc/sunset-python-2/."
-        # Quote: That means that we will not improve it anymore after that day,
-        # even if someone finds a security problem in it. You should upgrade to
-        # Python 3 as soon as you can. [..] So, in 2008, we announced that we
-        # would sunset Python 2 in 2015, and asked people to upgrade before
-        # then. Some did, but many did not. So, in 2014, we extended that
-        # sunset till 2020.
-      ];
-    };
-  }
-  // crossCompileEnv
-)
diff --git a/pkgs/development/interpreters/python/cpython/2.7/deterministic-build.patch b/pkgs/development/interpreters/python/cpython/2.7/deterministic-build.patch
deleted file mode 100644
index 98d9d339fa11..000000000000
--- a/pkgs/development/interpreters/python/cpython/2.7/deterministic-build.patch
+++ /dev/null
@@ -1,36 +0,0 @@
-diff -ur orig/Lib/py_compile.py new/Lib/py_compile.py
---- orig/Lib/py_compile.py
-+++ new/Lib/py_compile.py
-@@ -122,7 +122,10 @@
-         cfile = file + (__debug__ and 'c' or 'o')
-     with open(cfile, 'wb') as fc:
-         fc.write('\0\0\0\0')
--        wr_long(fc, timestamp)
-+        if "DETERMINISTIC_BUILD" in os.environ:
-+            fc.write('\0\0\0\0')
-+        else:
-+            wr_long(fc, timestamp)
-         marshal.dump(codeobject, fc)
-         fc.flush()
-         fc.seek(0, 0)
-diff -ur orig/Python/import.c new/Python/import.c
---- orig/Python/import.c
-+++ new/Python/import.c
-@@ -939,10 +939,12 @@
-         return;
-     }
-     /* Now write the true mtime (as a 32-bit field) */
--    fseek(fp, 4L, 0);
--    assert(mtime <= 0xFFFFFFFF);
--    PyMarshal_WriteLongToFile((long)mtime, fp, Py_MARSHAL_VERSION);
--    fflush(fp);
-+    if (Py_GETENV("DETERMINISTIC_BUILD") == NULL) {
-+        fseek(fp, 4L, 0);
-+        assert(mtime <= 0xFFFFFFFF);
-+        PyMarshal_WriteLongToFile((long)mtime, fp, Py_MARSHAL_VERSION);
-+        fflush(fp);
-+    }
-     fclose(fp);
-     if (Py_VerboseFlag)
-         PySys_WriteStderr("# wrote %s\n", cpathname);
-
diff --git a/pkgs/development/interpreters/python/cpython/2.7/find_library-gcc10.patch b/pkgs/development/interpreters/python/cpython/2.7/find_library-gcc10.patch
deleted file mode 100644
index 4627baf119c1..000000000000
--- a/pkgs/development/interpreters/python/cpython/2.7/find_library-gcc10.patch
+++ /dev/null
@@ -1,79 +0,0 @@
-Backport https://github.com/python/cpython/commit/82df3b3071bb003247c33eac4670775e9883c994
-and https://github.com/python/cpython/commit/27ac19cca2c639caaf6fedf3632fe6beb265f24f
-
-Fixes the check phase of python2Packages.cffi.
-
---- a/Lib/ctypes/util.py
-+++ b/Lib/ctypes/util.py
-@@ -87,6 +87,12 @@ elif os.name == "posix":
-     # Andreas Degert's find functions, using gcc, /sbin/ldconfig, objdump
-     import re, tempfile, errno
- 
-+    def _is_elf(filename):
-+        "Return True if the given file is an ELF file"
-+        elf_header = b'\x7fELF'
-+        with open(filename, 'rb') as thefile:
-+            return thefile.read(4) == elf_header
-+
-     def _findLib_gcc(name):
-         # Run GCC's linker with the -t (aka --trace) option and examine the
-         # library name it prints out. The GCC command will fail because we
-@@ -110,10 +116,17 @@ elif os.name == "posix":
-                 # the normal behaviour of GCC if linking fails
-                 if e.errno != errno.ENOENT:
-                     raise
--        res = re.search(expr, trace)
-+        res = re.findall(expr, trace)
-         if not res:
-             return None
--        return res.group(0)
-+
-+        for file in res:
-+            # Check if the given file is an elf file: gcc can report
-+            # some files that are linker scripts and not actual
-+            # shared objects. See bpo-41976 for more details
-+            if not _is_elf(file):
-+                continue
-+            return file
- 
- 
-     if sys.platform == "sunos5":
-@@ -237,8 +250,37 @@ elif os.name == "posix":
-         def _findSoname_ldconfig(name):
-             return None
- 
-+        def _findLib_ld(name):
-+            # See issue #9998 for why this is needed
-+            expr = r'[^\(\)\s]*lib%s\.[^\(\)\s]*' % re.escape(name)
-+            cmd = ['ld', '-t']
-+            libpath = os.environ.get('LD_LIBRARY_PATH')
-+            if libpath:
-+                for d in libpath.split(':'):
-+                    cmd.extend(['-L', d])
-+            cmd.extend(['-o', os.devnull, '-l%s' % name])
-+            result = None
-+            try:
-+                p = subprocess.Popen(cmd, stdout=subprocess.PIPE,
-+                                     stderr=subprocess.PIPE,
-+                                     universal_newlines=True)
-+                out, _ = p.communicate()
-+                res = re.findall(expr, out)
-+                for file in res:
-+                    # Check if the given file is an elf file: gcc can report
-+                    # some files that are linker scripts and not actual
-+                    # shared objects. See bpo-41976 for more details
-+                    if not _is_elf(file):
-+                        continue
-+                    return file
-+            except Exception:
-+                pass  # result will be None
-+            return result
-+
-         def find_library(name):
--            return _findSoname_ldconfig(name) or _get_soname(_findLib_gcc(name))
-+            # See issue #9998
-+            return _findSoname_ldconfig(name) or \
-+                   _get_soname(_findLib_gcc(name)) or _get_soname(_findLib_ld(name))
- 
- ################################################################
- # test code
diff --git a/pkgs/development/interpreters/python/cpython/2.7/nix-store-mtime.patch b/pkgs/development/interpreters/python/cpython/2.7/nix-store-mtime.patch
deleted file mode 100644
index 83f3fea1931b..000000000000
--- a/pkgs/development/interpreters/python/cpython/2.7/nix-store-mtime.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff -ru -x '*~' Python-2.7.1-orig/Python/import.c Python-2.7.1/Python/import.c
---- Python-2.7.1-orig/Python/import.c	2010-05-20 20:37:55.000000000 +0200
-+++ Python-2.7.1/Python/import.c	2011-01-04 15:55:11.000000000 +0100
-@@ -751,7 +751,7 @@
-         return NULL;
-     }
-     pyc_mtime = PyMarshal_ReadLongFromFile(fp);
--    if (pyc_mtime != mtime) {
-+    if (pyc_mtime != mtime && mtime != 1) {
-         if (Py_VerboseFlag)
-             PySys_WriteStderr("# %s has bad mtime\n", cpathname);
-         fclose(fp);
diff --git a/pkgs/development/interpreters/python/cpython/2.7/no-ldconfig.patch b/pkgs/development/interpreters/python/cpython/2.7/no-ldconfig.patch
deleted file mode 100644
index 2a6b2a20dd19..000000000000
--- a/pkgs/development/interpreters/python/cpython/2.7/no-ldconfig.patch
+++ /dev/null
@@ -1,117 +0,0 @@
-From 6b0f329a9f37110020ca02b35c8125391ef282b7 Mon Sep 17 00:00:00 2001
-From: Frederik Rietdijk <fridh@fridh.nl>
-Date: Sat, 24 Dec 2016 15:56:10 +0100
-Subject: [PATCH] no ldconfig
-
----
- Lib/ctypes/util.py | 35 +----------------------------------
- Lib/uuid.py        | 47 -----------------------------------------------
- 2 files changed, 1 insertion(+), 81 deletions(-)
-
-diff --git a/Lib/ctypes/util.py b/Lib/ctypes/util.py
-index ab10ec5..f253e34 100644
---- a/Lib/ctypes/util.py
-+++ b/Lib/ctypes/util.py
-@@ -235,40 +235,7 @@ elif os.name == "posix":
-     else:
- 
-         def _findSoname_ldconfig(name):
--            import struct
--            if struct.calcsize('l') == 4:
--                machine = os.uname()[4] + '-32'
--            else:
--                machine = os.uname()[4] + '-64'
--            mach_map = {
--                'x86_64-64': 'libc6,x86-64',
--                'ppc64-64': 'libc6,64bit',
--                'sparc64-64': 'libc6,64bit',
--                's390x-64': 'libc6,64bit',
--                'ia64-64': 'libc6,IA-64',
--                }
--            abi_type = mach_map.get(machine, 'libc6')
--
--            # XXX assuming GLIBC's ldconfig (with option -p)
--            expr = r'\s+(lib%s\.[^\s]+)\s+\(%s' % (re.escape(name), abi_type)
--
--            env = dict(os.environ)
--            env['LC_ALL'] = 'C'
--            env['LANG'] = 'C'
--            null = open(os.devnull, 'wb')
--            try:
--                with null:
--                    p = subprocess.Popen(['/sbin/ldconfig', '-p'],
--                                          stderr=null,
--                                          stdout=subprocess.PIPE,
--                                          env=env)
--            except OSError:  # E.g. command not found
--                return None
--            [data, _] = p.communicate()
--            res = re.search(expr, data)
--            if not res:
--                return None
--            return res.group(1)
-+            return None
- 
-         def find_library(name):
-             return _findSoname_ldconfig(name) or _get_soname(_findLib_gcc(name))
-diff --git a/Lib/uuid.py b/Lib/uuid.py
-index 7432032..05eeee5 100644
---- a/Lib/uuid.py
-+++ b/Lib/uuid.py
-@@ -441,53 +441,6 @@ def _netbios_getnode():
- 
- # If ctypes is available, use it to find system routines for UUID generation.
- _uuid_generate_time = _UuidCreate = None
--try:
--    import ctypes, ctypes.util
--    import sys
--
--    # The uuid_generate_* routines are provided by libuuid on at least
--    # Linux and FreeBSD, and provided by libc on Mac OS X.
--    _libnames = ['uuid']
--    if not sys.platform.startswith('win'):
--        _libnames.append('c')
--    for libname in _libnames:
--        try:
--            lib = ctypes.CDLL(ctypes.util.find_library(libname))
--        except:
--            continue
--        if hasattr(lib, 'uuid_generate_time'):
--            _uuid_generate_time = lib.uuid_generate_time
--            break
--    del _libnames
--
--    # The uuid_generate_* functions are broken on MacOS X 10.5, as noted
--    # in issue #8621 the function generates the same sequence of values
--    # in the parent process and all children created using fork (unless
--    # those children use exec as well).
--    #
--    # Assume that the uuid_generate functions are broken from 10.5 onward,
--    # the test can be adjusted when a later version is fixed.
--    if sys.platform == 'darwin':
--        import os
--        if int(os.uname()[2].split('.')[0]) >= 9:
--            _uuid_generate_time = None
--
--    # On Windows prior to 2000, UuidCreate gives a UUID containing the
--    # hardware address.  On Windows 2000 and later, UuidCreate makes a
--    # random UUID and UuidCreateSequential gives a UUID containing the
--    # hardware address.  These routines are provided by the RPC runtime.
--    # NOTE:  at least on Tim's WinXP Pro SP2 desktop box, while the last
--    # 6 bytes returned by UuidCreateSequential are fixed, they don't appear
--    # to bear any relationship to the MAC address of any network device
--    # on the box.
--    try:
--        lib = ctypes.windll.rpcrt4
--    except:
--        lib = None
--    _UuidCreate = getattr(lib, 'UuidCreateSequential',
--                          getattr(lib, 'UuidCreate', None))
--except:
--    pass
- 
- def _unixdll_getnode():
-     """Get the hardware address on Unix using ctypes."""
--- 
-2.11.0
-
diff --git a/pkgs/development/interpreters/python/cpython/2.7/profile-task.patch b/pkgs/development/interpreters/python/cpython/2.7/profile-task.patch
deleted file mode 100644
index 9c085657ac9d..000000000000
--- a/pkgs/development/interpreters/python/cpython/2.7/profile-task.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-Backport from CPython 3.8 of a good list of tests to run for PGO.
-
-Upstream commit:
-  https://github.com/python/cpython/commit/4e16a4a31
-
-Upstream discussion:
-  https://bugs.python.org/issue36044
-
-diff --git a/Makefile.pre.in b/Makefile.pre.in
-index 00fdd21ce..713dc1e53 100644
---- a/Makefile.pre.in
-+++ b/Makefile.pre.in
-@@ -259,7 +259,7 @@ TCLTK_LIBS=
- # The task to run while instrumented when building the profile-opt target.
- # We exclude unittests with -x that take a rediculious amount of time to
- # run in the instrumented training build or do not provide much value.
--PROFILE_TASK=-m test.regrtest --pgo -x test_asyncore test_gdb test_multiprocessing test_subprocess
-+PROFILE_TASK=-m test.regrtest --pgo test_array test_base64 test_binascii test_binop test_bisect test_bytes test_bz2 test_cmath test_codecs test_collections test_complex test_dataclasses test_datetime test_decimal test_difflib test_embed test_float test_fstring test_functools test_generators test_hashlib test_heapq test_int test_itertools test_json test_long test_lzma test_math test_memoryview test_operator test_ordered_dict test_pickle test_pprint test_re test_set test_sqlite test_statistics test_struct test_tabnanny test_time test_unicode test_xml_etree test_xml_etree_c
- 
- # report files for gcov / lcov coverage report
- COVERAGE_INFO= $(abs_builddir)/coverage.info
diff --git a/pkgs/development/interpreters/python/cpython/2.7/python-2.7-distutils-C++.patch b/pkgs/development/interpreters/python/cpython/2.7/python-2.7-distutils-C++.patch
deleted file mode 100644
index 78d9272d098a..000000000000
--- a/pkgs/development/interpreters/python/cpython/2.7/python-2.7-distutils-C++.patch
+++ /dev/null
@@ -1,259 +0,0 @@
---- a/Lib/distutils/cygwinccompiler.py
-+++ b/Lib/distutils/cygwinccompiler.py
-@@ -117,8 +117,10 @@
-         # dllwrap 2.10.90 is buggy
-         if self.ld_version >= "2.10.90":
-             self.linker_dll = "gcc"
-+            self.linker_dll_cxx = "g++"
-         else:
-             self.linker_dll = "dllwrap"
-+            self.linker_dll_cxx = "dllwrap"
- 
-         # ld_version >= "2.13" support -shared so use it instead of
-         # -mdll -static
-@@ -132,9 +134,13 @@
-         self.set_executables(compiler='gcc -mcygwin -O -Wall',
-                              compiler_so='gcc -mcygwin -mdll -O -Wall',
-                              compiler_cxx='g++ -mcygwin -O -Wall',
-+                             compiler_so_cxx='g++ -mcygwin -mdll -O -Wall',
-                              linker_exe='gcc -mcygwin',
-                              linker_so=('%s -mcygwin %s' %
--                                        (self.linker_dll, shared_option)))
-+                                        (self.linker_dll, shared_option)),
-+                             linker_exe_cxx='g++ -mcygwin',
-+                             linker_so_cxx=('%s -mcygwin %s' %
-+                                            (self.linker_dll_cxx, shared_option)))
- 
-         # cygwin and mingw32 need different sets of libraries
-         if self.gcc_version == "2.91.57":
-@@ -160,8 +166,12 @@
-                 raise CompileError, msg
-         else: # for other files use the C-compiler
-             try:
--                self.spawn(self.compiler_so + cc_args + [src, '-o', obj] +
--                           extra_postargs)
-+                if self.detect_language(src) == 'c++':
-+                    self.spawn(self.compiler_so_cxx + cc_args + [src, '-o', obj] +
-+                               extra_postargs)
-+                else:
-+                    self.spawn(self.compiler_so + cc_args + [src, '-o', obj] +
-+                               extra_postargs)
-             except DistutilsExecError, msg:
-                 raise CompileError, msg
- 
-@@ -327,9 +337,14 @@
-         self.set_executables(compiler='gcc%s -O -Wall' % no_cygwin,
-                              compiler_so='gcc%s -mdll -O -Wall' % no_cygwin,
-                              compiler_cxx='g++%s -O -Wall' % no_cygwin,
-+                             compiler_so_cxx='g++%s -mdll -O -Wall' % no_cygwin,
-                              linker_exe='gcc%s' % no_cygwin,
-                              linker_so='%s%s %s %s'
-                                     % (self.linker_dll, no_cygwin,
-+                                       shared_option, entry_point),
-+                             linker_exe_cxx='g++%s' % no_cygwin,
-+                             linker_so_cxx='%s%s %s %s'
-+                                    % (self.linker_dll_cxx, no_cygwin,
-                                        shared_option, entry_point))
-         # Maybe we should also append -mthreads, but then the finished
-         # dlls need another dll (mingwm10.dll see Mingw32 docs)
---- a/Lib/distutils/emxccompiler.py
-+++ b/Lib/distutils/emxccompiler.py
-@@ -65,8 +65,12 @@
-         # XXX optimization, warnings etc. should be customizable.
-         self.set_executables(compiler='gcc -Zomf -Zmt -O3 -fomit-frame-pointer -mprobe -Wall',
-                              compiler_so='gcc -Zomf -Zmt -O3 -fomit-frame-pointer -mprobe -Wall',
-+                             compiler_cxx='g++ -Zomf -Zmt -O3 -fomit-frame-pointer -mprobe -Wall',
-+                             compiler_so_cxx='g++ -Zomf -Zmt -O3 -fomit-frame-pointer -mprobe -Wall',
-                              linker_exe='gcc -Zomf -Zmt -Zcrtdll',
--                             linker_so='gcc -Zomf -Zmt -Zcrtdll -Zdll')
-+                             linker_so='gcc -Zomf -Zmt -Zcrtdll -Zdll',
-+                             linker_exe_cxx='g++ -Zomf -Zmt -Zcrtdll',
-+                             linker_so_cxx='g++ -Zomf -Zmt -Zcrtdll -Zdll')
- 
-         # want the gcc library statically linked (so that we don't have
-         # to distribute a version dependent on the compiler we have)
-@@ -83,8 +87,12 @@
-                 raise CompileError, msg
-         else: # for other files use the C-compiler
-             try:
--                self.spawn(self.compiler_so + cc_args + [src, '-o', obj] +
--                           extra_postargs)
-+                if self.detect_language(src) == 'c++':
-+                    self.spawn(self.compiler_so_cxx + cc_args + [src, '-o', obj] +
-+                               extra_postargs)
-+                else:
-+                    self.spawn(self.compiler_so + cc_args + [src, '-o', obj] +
-+                               extra_postargs)
-             except DistutilsExecError, msg:
-                 raise CompileError, msg
- 
---- a/Lib/distutils/sysconfig.py
-+++ b/Lib/distutils/sysconfig.py
-@@ -170,10 +170,12 @@
-                 _osx_support.customize_compiler(_config_vars)
-                 _config_vars['CUSTOMIZED_OSX_COMPILER'] = 'True'
- 
--        (cc, cxx, cflags, ccshared, ldshared, so_ext, ar, ar_flags) = \
--            get_config_vars('CC', 'CXX', 'CFLAGS',
--                            'CCSHARED', 'LDSHARED', 'SO', 'AR',
--                            'ARFLAGS')
-+        (cc, cxx, ccshared, ldshared, ldcxxshared, so_ext, ar, ar_flags) = \
-+            get_config_vars('CC', 'CXX', 'CCSHARED', 'LDSHARED', 'LDCXXSHARED',
-+                            'SO', 'AR', 'ARFLAGS')
-+
-+        cflags = ''
-+        cxxflags = ''
- 
-         if 'CC' in os.environ:
-             newcc = os.environ['CC']
-@@ -188,19 +190,27 @@
-             cxx = os.environ['CXX']
-         if 'LDSHARED' in os.environ:
-             ldshared = os.environ['LDSHARED']
-+        if 'LDCXXSHARED' in os.environ:
-+            ldcxxshared = os.environ['LDCXXSHARED']
-         if 'CPP' in os.environ:
-             cpp = os.environ['CPP']
-         else:
-             cpp = cc + " -E"           # not always
-         if 'LDFLAGS' in os.environ:
-             ldshared = ldshared + ' ' + os.environ['LDFLAGS']
-+            ldcxxshared = ldcxxshared + ' ' + os.environ['LDFLAGS']
-         if 'CFLAGS' in os.environ:
-             cflags = cflags + ' ' + os.environ['CFLAGS']
-             ldshared = ldshared + ' ' + os.environ['CFLAGS']
-+        if 'CXXFLAGS' in os.environ:
-+            cxxflags = os.environ['CXXFLAGS']
-+            ldcxxshared = ldcxxshared + ' ' + os.environ['CXXFLAGS']
-         if 'CPPFLAGS' in os.environ:
-             cpp = cpp + ' ' + os.environ['CPPFLAGS']
-             cflags = cflags + ' ' + os.environ['CPPFLAGS']
-+            cxxflags = cxxflags + ' ' + os.environ['CPPFLAGS']
-             ldshared = ldshared + ' ' + os.environ['CPPFLAGS']
-+            ldcxxshared = ldcxxshared + ' ' + os.environ['CPPFLAGS']
-         if 'AR' in os.environ:
-             ar = os.environ['AR']
-         if 'ARFLAGS' in os.environ:
-@@ -209,13 +219,17 @@
-             archiver = ar + ' ' + ar_flags
- 
-         cc_cmd = cc + ' ' + cflags
-+        cxx_cmd = cxx + ' ' + cxxflags
-         compiler.set_executables(
-             preprocessor=cpp,
-             compiler=cc_cmd,
-             compiler_so=cc_cmd + ' ' + ccshared,
--            compiler_cxx=cxx,
-+            compiler_cxx=cxx_cmd,
-+            compiler_so_cxx=cxx_cmd + ' ' + ccshared,
-             linker_so=ldshared,
-             linker_exe=cc,
-+            linker_so_cxx=ldcxxshared,
-+            linker_exe_cxx=cxx,
-             archiver=archiver)
- 
-         compiler.shared_lib_extension = so_ext
---- a/Lib/distutils/unixccompiler.py
-+++ b/Lib/distutils/unixccompiler.py
-@@ -55,14 +55,17 @@
-     # are pretty generic; they will probably have to be set by an outsider
-     # (eg. using information discovered by the sysconfig about building
-     # Python extensions).
--    executables = {'preprocessor' : None,
--                   'compiler'     : ["cc"],
--                   'compiler_so'  : ["cc"],
--                   'compiler_cxx' : ["cc"],
--                   'linker_so'    : ["cc", "-shared"],
--                   'linker_exe'   : ["cc"],
--                   'archiver'     : ["ar", "-cr"],
--                   'ranlib'       : None,
-+    executables = {'preprocessor'    : None,
-+                   'compiler'        : ["cc"],
-+                   'compiler_so'     : ["cc"],
-+                   'compiler_cxx'    : ["c++"],
-+                   'compiler_so_cxx' : ["c++"],
-+                   'linker_so'       : ["cc", "-shared"],
-+                   'linker_exe'      : ["cc"],
-+                   'linker_so_cxx'   : ["c++", "-shared"],
-+                   'linker_exe_cxx'  : ["c++"],
-+                   'archiver'        : ["ar", "-cr"],
-+                   'ranlib'          : None,
-                   }
- 
-     if sys.platform[:6] == "darwin":
-@@ -112,12 +115,19 @@
- 
-     def _compile(self, obj, src, ext, cc_args, extra_postargs, pp_opts):
-         compiler_so = self.compiler_so
-+        compiler_so_cxx = self.compiler_so_cxx
-         if sys.platform == 'darwin':
-             compiler_so = _osx_support.compiler_fixup(compiler_so,
-                                                     cc_args + extra_postargs)
-+            compiler_so_cxx = _osx_support.compiler_fixup(compiler_so_cxx,
-+                                                    cc_args + extra_postargs)
-         try:
--            self.spawn(compiler_so + cc_args + [src, '-o', obj] +
--                       extra_postargs)
-+            if self.detect_language(src) == 'c++':
-+                self.spawn(compiler_so_cxx + cc_args + [src, '-o', obj] +
-+                           extra_postargs)
-+            else:
-+                self.spawn(compiler_so + cc_args + [src, '-o', obj] +
-+                           extra_postargs)
-         except DistutilsExecError, msg:
-             raise CompileError, msg
- 
-@@ -174,23 +184,16 @@
-                 ld_args.extend(extra_postargs)
-             self.mkpath(os.path.dirname(output_filename))
-             try:
--                if target_desc == CCompiler.EXECUTABLE:
--                    linker = self.linker_exe[:]
-+                if target_lang == "c++":
-+                    if target_desc == CCompiler.EXECUTABLE:
-+                        linker = self.linker_exe_cxx[:]
-+                    else:
-+                        linker = self.linker_so_cxx[:]
-                 else:
--                    linker = self.linker_so[:]
--                if target_lang == "c++" and self.compiler_cxx:
--                    # skip over environment variable settings if /usr/bin/env
--                    # is used to set up the linker's environment.
--                    # This is needed on OSX. Note: this assumes that the
--                    # normal and C++ compiler have the same environment
--                    # settings.
--                    i = 0
--                    if os.path.basename(linker[0]) == "env":
--                        i = 1
--                        while '=' in linker[i]:
--                            i = i + 1
--
--                    linker[i] = self.compiler_cxx[i]
-+                    if target_desc == CCompiler.EXECUTABLE:
-+                        linker = self.linker_exe[:]
-+                    else:
-+                        linker = self.linker_so[:]
- 
-                 if sys.platform == 'darwin':
-                     linker = _osx_support.compiler_fixup(linker, ld_args)
---- a/Lib/_osx_support.py
-+++ b/Lib/_osx_support.py
-@@ -14,13 +14,13 @@
- # configuration variables that may contain universal build flags,
- # like "-arch" or "-isdkroot", that may need customization for
- # the user environment
--_UNIVERSAL_CONFIG_VARS = ('CFLAGS', 'LDFLAGS', 'CPPFLAGS', 'BASECFLAGS',
--                            'BLDSHARED', 'LDSHARED', 'CC', 'CXX',
--                            'PY_CFLAGS', 'PY_LDFLAGS', 'PY_CPPFLAGS',
--                            'PY_CORE_CFLAGS')
-+_UNIVERSAL_CONFIG_VARS = ('CFLAGS', 'CXXFLAGS', 'LDFLAGS', 'CPPFLAGS',
-+                          'BASECFLAGS', 'BLDSHARED', 'LDSHARED', 'LDCXXSHARED',
-+                          'CC', 'CXX', 'PY_CFLAGS', 'PY_LDFLAGS',
-+                          'PY_CPPFLAGS', 'PY_CORE_CFLAGS')
- 
- # configuration variables that may contain compiler calls
--_COMPILER_CONFIG_VARS = ('BLDSHARED', 'LDSHARED', 'CC', 'CXX')
-+_COMPILER_CONFIG_VARS = ('BLDSHARED', 'LDSHARED', 'LDCXXSHARED', 'CC', 'CXX')
- 
- # prefix added to original configuration variable names
- _INITPRE = '_OSX_SUPPORT_INITIAL_'
\ No newline at end of file
diff --git a/pkgs/development/interpreters/python/cpython/2.7/search-path.patch b/pkgs/development/interpreters/python/cpython/2.7/search-path.patch
deleted file mode 100644
index 2e7b7526c0ce..000000000000
--- a/pkgs/development/interpreters/python/cpython/2.7/search-path.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-diff -rc Python-2.4.4-orig/setup.py Python-2.4.4/setup.py
-*** Python-2.4.4-orig/setup.py	2006-10-08 19:41:25.000000000 +0200
---- Python-2.4.4/setup.py	2007-05-27 16:04:54.000000000 +0200
-***************
-*** 279,288 ****
-          # Check for AtheOS which has libraries in non-standard locations
-          if platform == 'atheos':
-              lib_dirs += ['/system/libs', '/atheos/autolnk/lib']
--             lib_dirs += os.getenv('LIBRARY_PATH', '').split(os.pathsep)
-              inc_dirs += ['/system/include', '/atheos/autolnk/include']
--             inc_dirs += os.getenv('C_INCLUDE_PATH', '').split(os.pathsep)
-  
-          # OSF/1 and Unixware have some stuff in /usr/ccs/lib (like -ldb)
-          if platform in ['osf1', 'unixware7', 'openunix8']:
-              lib_dirs += ['/usr/ccs/lib']
---- 279,289 ----
-          # Check for AtheOS which has libraries in non-standard locations
-          if platform == 'atheos':
-              lib_dirs += ['/system/libs', '/atheos/autolnk/lib']
-              inc_dirs += ['/system/include', '/atheos/autolnk/include']
-  
-+         lib_dirs += os.getenv('LIBRARY_PATH', '').split(os.pathsep)
-+         inc_dirs += os.getenv('C_INCLUDE_PATH', '').split(os.pathsep)
-+         
-          # OSF/1 and Unixware have some stuff in /usr/ccs/lib (like -ldb)
-          if platform in ['osf1', 'unixware7', 'openunix8']:
-              lib_dirs += ['/usr/ccs/lib']
diff --git a/pkgs/development/interpreters/python/cpython/2.7/use-correct-tcl-tk-on-darwin.patch b/pkgs/development/interpreters/python/cpython/2.7/use-correct-tcl-tk-on-darwin.patch
deleted file mode 100644
index b73f62b97ec5..000000000000
--- a/pkgs/development/interpreters/python/cpython/2.7/use-correct-tcl-tk-on-darwin.patch
+++ /dev/null
@@ -1,48 +0,0 @@
-diff --git a/setup.py b/setup.py
-index 2779658..902d0eb 100644
---- a/setup.py
-+++ b/setup.py
-@@ -1699,9 +1699,6 @@ class PyBuildExt(build_ext):
-         # Rather than complicate the code below, detecting and building
-         # AquaTk is a separate method. Only one Tkinter will be built on
-         # Darwin - either AquaTk, if it is found, or X11 based Tk.
--        if (host_platform == 'darwin' and
--            self.detect_tkinter_darwin(inc_dirs, lib_dirs)):
--            return
-
-         # Assume we haven't found any of the libraries or include files
-         # The versions with dots are used on Unix, and the versions without
-@@ -1747,22 +1744,6 @@ class PyBuildExt(build_ext):
-             if dir not in include_dirs:
-                 include_dirs.append(dir)
-
--        # Check for various platform-specific directories
--        if host_platform == 'sunos5':
--            include_dirs.append('/usr/openwin/include')
--            added_lib_dirs.append('/usr/openwin/lib')
--        elif os.path.exists('/usr/X11R6/include'):
--            include_dirs.append('/usr/X11R6/include')
--            added_lib_dirs.append('/usr/X11R6/lib64')
--            added_lib_dirs.append('/usr/X11R6/lib')
--        elif os.path.exists('/usr/X11R5/include'):
--            include_dirs.append('/usr/X11R5/include')
--            added_lib_dirs.append('/usr/X11R5/lib')
--        else:
--            # Assume default location for X11
--            include_dirs.append('/usr/X11/include')
--            added_lib_dirs.append('/usr/X11/lib')
--
-         # If Cygwin, then verify that X is installed before proceeding
-         if host_platform == 'cygwin':
-             x11_inc = find_file('X11/Xlib.h', [], include_dirs)
-@@ -1786,10 +1767,6 @@ class PyBuildExt(build_ext):
-         if host_platform in ['aix3', 'aix4']:
-             libs.append('ld')
-
--        # Finally, link with the X11 libraries (not appropriate on cygwin)
--        if host_platform != "cygwin":
--            libs.append('X11')
--
-         ext = Extension('_tkinter', ['_tkinter.c', 'tkappinit.c'],
-                         define_macros=[('WITH_APPINIT', 1)] + defs,
-                         include_dirs = include_dirs,
diff --git a/pkgs/development/interpreters/python/cpython/3.7/no-win64-workaround.patch b/pkgs/development/interpreters/python/cpython/3.7/no-win64-workaround.patch
deleted file mode 100644
index 685b1e83944e..000000000000
--- a/pkgs/development/interpreters/python/cpython/3.7/no-win64-workaround.patch
+++ /dev/null
@@ -1,37 +0,0 @@
-From e6b247c8e524dbe5fc03b3492f628d0d5348bc49 Mon Sep 17 00:00:00 2001
-From: Victor Stinner <vstinner@redhat.com>
-Date: Tue, 18 Dec 2018 14:47:21 +0100
-Subject: [PATCH] bpo-35523: Remove ctypes callback workaround (GH-11211)
-
-Remove ctypes callback workaround: no longer create a callback at startup.
-Avoid SELinux alert on "import ctypes" and "import uuid".
----
- Lib/ctypes/__init__.py                                       | 5 -----
- .../next/Library/2018-12-18-13-52-13.bpo-35523.SkoMno.rst    | 2 ++
- 2 files changed, 2 insertions(+), 5 deletions(-)
- create mode 100644 Misc/NEWS.d/next/Library/2018-12-18-13-52-13.bpo-35523.SkoMno.rst
-
-diff --git a/Lib/ctypes/__init__.py b/Lib/ctypes/__init__.py
-index 6146773988648..5f78beda5866e 100644
---- a/Lib/ctypes/__init__.py
-+++ b/Lib/ctypes/__init__.py
-@@ -266,11 +266,6 @@ def _reset_cache():
-     # _SimpleCData.c_char_p_from_param
-     POINTER(c_char).from_param = c_char_p.from_param
-     _pointer_type_cache[None] = c_void_p
--    # XXX for whatever reasons, creating the first instance of a callback
--    # function is needed for the unittests on Win64 to succeed.  This MAY
--    # be a compiler bug, since the problem occurs only when _ctypes is
--    # compiled with the MS SDK compiler.  Or an uninitialized variable?
--    CFUNCTYPE(c_int)(lambda: None)
- 
- def create_unicode_buffer(init, size=None):
-     """create_unicode_buffer(aString) -> character array
-diff --git a/Misc/NEWS.d/next/Library/2018-12-18-13-52-13.bpo-35523.SkoMno.rst b/Misc/NEWS.d/next/Library/2018-12-18-13-52-13.bpo-35523.SkoMno.rst
-new file mode 100644
-index 0000000000000..94a9fd257383e
---- /dev/null
-+++ b/Misc/NEWS.d/next/Library/2018-12-18-13-52-13.bpo-35523.SkoMno.rst
-@@ -0,0 +1,2 @@
-+Remove :mod:`ctypes` callback workaround: no longer create a callback at
-+startup. Avoid SELinux alert on ``import ctypes`` and ``import uuid``.
diff --git a/pkgs/development/interpreters/python/cpython/docs/2.7-html.nix b/pkgs/development/interpreters/python/cpython/docs/2.7-html.nix
deleted file mode 100644
index e706fc0b9125..000000000000
--- a/pkgs/development/interpreters/python/cpython/docs/2.7-html.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-# This file was generated and will be overwritten by ./generate.sh
-
-{
-  stdenv,
-  lib,
-  fetchurl,
-}:
-
-stdenv.mkDerivation {
-  pname = "python27-docs-html";
-  version = "2.7.18";
-
-  src = fetchurl {
-    url = "https://www.python.org/ftp/python/doc/2.7.18/python-2.7.18-docs-html.tar.bz2";
-    sha256 = "03igxwpqc2lvzspnj78zz1prnmfwwj00jbvh1wsxvb0wayd5wi10";
-  };
-  installPhase = ''
-    mkdir -p $out/share/doc/python27
-    cp -R ./ $out/share/doc/python27/html
-  '';
-  meta = {
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/development/interpreters/python/cpython/docs/2.7-pdf-a4.nix b/pkgs/development/interpreters/python/cpython/docs/2.7-pdf-a4.nix
deleted file mode 100644
index 31d8a2fe337f..000000000000
--- a/pkgs/development/interpreters/python/cpython/docs/2.7-pdf-a4.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-# This file was generated and will be overwritten by ./generate.sh
-
-{
-  stdenv,
-  lib,
-  fetchurl,
-}:
-
-stdenv.mkDerivation {
-  pname = "python27-docs-pdf-a4";
-  version = "2.7.18";
-
-  src = fetchurl {
-    url = "https://www.python.org/ftp/python/doc/2.7.18/python-2.7.18-docs-pdf-a4.tar.bz2";
-    sha256 = "0rxb2fpxwivjpk5wi2pl1fqibr4khf9s0yq6a49k9b4awi9nkb6v";
-  };
-  installPhase = ''
-    mkdir -p $out/share/doc/python27
-    cp -R ./ $out/share/doc/python27/pdf-a4
-  '';
-  meta = {
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/development/interpreters/python/cpython/docs/2.7-pdf-letter.nix b/pkgs/development/interpreters/python/cpython/docs/2.7-pdf-letter.nix
deleted file mode 100644
index 7ee205efc947..000000000000
--- a/pkgs/development/interpreters/python/cpython/docs/2.7-pdf-letter.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-# This file was generated and will be overwritten by ./generate.sh
-
-{
-  stdenv,
-  lib,
-  fetchurl,
-}:
-
-stdenv.mkDerivation {
-  pname = "python27-docs-pdf-letter";
-  version = "2.7.18";
-
-  src = fetchurl {
-    url = "https://www.python.org/ftp/python/doc/2.7.18/python-2.7.18-docs-pdf-letter.tar.bz2";
-    sha256 = "07hbqvrdlq01cb95r1574bxqqhiqbkj4f92wzlq4d6dq1l272nan";
-  };
-  installPhase = ''
-    mkdir -p $out/share/doc/python27
-    cp -R ./ $out/share/doc/python27/pdf-letter
-  '';
-  meta = {
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/development/interpreters/python/cpython/docs/2.7-text.nix b/pkgs/development/interpreters/python/cpython/docs/2.7-text.nix
deleted file mode 100644
index 8caea548ffa0..000000000000
--- a/pkgs/development/interpreters/python/cpython/docs/2.7-text.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-# This file was generated and will be overwritten by ./generate.sh
-
-{
-  stdenv,
-  lib,
-  fetchurl,
-}:
-
-stdenv.mkDerivation {
-  pname = "python27-docs-text";
-  version = "2.7.18";
-
-  src = fetchurl {
-    url = "https://www.python.org/ftp/python/doc/2.7.18/python-2.7.18-docs-text.tar.bz2";
-    sha256 = "1wj7mxs52kp5lmn5mvv574sygkfnk00kbz9ya9c03yfq5dd5nvy8";
-  };
-  installPhase = ''
-    mkdir -p $out/share/doc/python27
-    cp -R ./ $out/share/doc/python27/text
-  '';
-  meta = {
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/development/interpreters/python/cpython/docs/default.nix b/pkgs/development/interpreters/python/cpython/docs/default.nix
index a2d6a35ba8b5..d5cc62a92120 100644
--- a/pkgs/development/interpreters/python/cpython/docs/default.nix
+++ b/pkgs/development/interpreters/python/cpython/docs/default.nix
@@ -8,36 +8,24 @@ let
   pythonDocs = {
     html = {
       recurseForDerivations = true;
-      python27 = import ./2.7-html.nix {
-        inherit stdenv fetchurl lib;
-      };
       python310 = import ./3.10-html.nix {
         inherit stdenv fetchurl lib;
       };
     };
     pdf_a4 = {
       recurseForDerivations = true;
-      python27 = import ./2.7-pdf-a4.nix {
-        inherit stdenv fetchurl lib;
-      };
       python310 = import ./3.10-pdf-a4.nix {
         inherit stdenv fetchurl lib;
       };
     };
     pdf_letter = {
       recurseForDerivations = true;
-      python27 = import ./2.7-pdf-letter.nix {
-        inherit stdenv fetchurl lib;
-      };
       python310 = import ./3.10-pdf-letter.nix {
         inherit stdenv fetchurl lib;
       };
     };
     text = {
       recurseForDerivations = true;
-      python27 = import ./2.7-text.nix {
-        inherit stdenv fetchurl lib;
-      };
       python310 = import ./3.10-text.nix {
         inherit stdenv fetchurl lib;
       };
diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index 11a150d78506..d87e115892b8 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -30,18 +30,6 @@
   in
   {
 
-    python27 = callPackage ./cpython/2.7 {
-      self = __splicedPackages.python27;
-      sourceVersion = {
-        major = "2";
-        minor = "7";
-        patch = "18";
-        suffix = ".12"; # ActiveState's Python 2 extended support
-      };
-      hash = "sha256-RuEgfpags9wJm9Xe0daotqUx4knABEUc7DvtgnQXEfE=";
-      inherit passthruFun;
-    };
-
     python311 = callPackage ./cpython {
       self = __splicedPackages.python311;
       sourceVersion = {
diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
index aeb5582e4c8b..000b23a6955a 100644
--- a/pkgs/development/interpreters/python/python-packages-base.nix
+++ b/pkgs/development/interpreters/python/python-packages-base.nix
@@ -102,7 +102,11 @@ let
     );
 
   mkPythonDerivation =
-    if python.isPy3k then ./mk-python-derivation.nix else ./python2/mk-python-derivation.nix;
+    if python.isPy3k then
+      ./mk-python-derivation.nix
+    else
+      # Python 2 build infrastructure lives with its only consumers (resholve, pypy27).
+      ../../misc/resholve/python2/mk-python-derivation.nix;
 
   buildPythonPackage = makeOverridablePythonPackage (
     overrideStdenvCompat (
diff --git a/pkgs/development/interpreters/python/python2/mk-python-derivation.nix b/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
deleted file mode 100644
index e6e660d704e5..000000000000
--- a/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
+++ /dev/null
@@ -1,324 +0,0 @@
-# Generic builder only used for EOL and deprecated Python 2.
-
-{
-  lib,
-  config,
-  python,
-  # Allow passing in a custom stdenv to buildPython*.override
-  stdenv,
-  wrapPython,
-  unzip,
-  ensureNewerSourcesForZipFilesHook,
-  # Whether the derivation provides a Python module or not.
-  toPythonModule,
-  namePrefix,
-  update-python-libraries,
-  setuptools,
-  pipBuildHook,
-  pipInstallHook,
-  pythonCatchConflictsHook,
-  pythonImportsCheckHook,
-  pythonOutputDistHook,
-  pythonRemoveBinBytecodeHook,
-  pythonRemoveTestsDirHook,
-  setuptoolsBuildHook,
-  wheelUnpackHook,
-  eggUnpackHook,
-  eggBuildHook,
-  eggInstallHook,
-}:
-lib.extendMkDerivation {
-  constructDrv = stdenv.mkDerivation;
-
-  excludeDrvArgNames = [
-    "disabled"
-    "checkPhase"
-    "checkInputs"
-    "nativeCheckInputs"
-    "doCheck"
-    "doInstallCheck"
-    "dontWrapPythonPrograms"
-    "catchConflicts"
-    "format"
-    "disabledTestPaths"
-  ];
-
-  extendDrvArgs =
-    finalAttrs:
-    {
-      name ? "${attrs.pname}-${attrs.version}",
-
-      # Build-time dependencies for the package
-      nativeBuildInputs ? [ ],
-
-      # Run-time dependencies for the package
-      buildInputs ? [ ],
-
-      # Dependencies needed for running the checkPhase.
-      # These are added to buildInputs when doCheck = true.
-      checkInputs ? [ ],
-      nativeCheckInputs ? [ ],
-
-      # propagate build dependencies so in case we have A -> B -> C,
-      # C can import package A propagated by B
-      propagatedBuildInputs ? [ ],
-
-      # DEPRECATED: use propagatedBuildInputs
-      pythonPath ? [ ],
-
-      # Enabled to detect some (native)BuildInputs mistakes
-      strictDeps ? true,
-
-      outputs ? [ "out" ],
-
-      # used to disable derivation, useful for specific python versions
-      disabled ? false,
-
-      # Raise an error if two packages are installed with the same name
-      # TODO: For cross we probably need a different PYTHONPATH, or not
-      # add the runtime deps until after buildPhase.
-      catchConflicts ? (python.stdenv.hostPlatform == python.stdenv.buildPlatform),
-
-      # Additional arguments to pass to the makeWrapper function, which wraps
-      # generated binaries.
-      makeWrapperArgs ? [ ],
-
-      # Skip wrapping of python programs altogether
-      dontWrapPythonPrograms ? false,
-
-      # Don't use Pip to install a wheel
-      # Note this is actually a variable for the pipInstallPhase in pip's setupHook.
-      # It's included here to prevent an infinite recursion.
-      dontUsePipInstall ? false,
-
-      # Skip setting the PYTHONNOUSERSITE environment variable in wrapped programs
-      permitUserSite ? false,
-
-      # Remove bytecode from bin folder.
-      # When a Python script has the extension `.py`, bytecode is generated
-      # Typically, executables in bin have no extension, so no bytecode is generated.
-      # However, some packages do provide executables with extensions, and thus bytecode is generated.
-      removeBinBytecode ? true,
-
-      # Several package formats are supported.
-      # "setuptools" : Install a common setuptools/distutils based package. This builds a wheel.
-      # "wheel" : Install from a pre-compiled wheel.
-      # "pyproject": Install a package using a ``pyproject.toml`` file (PEP517). This builds a wheel.
-      # "egg": Install a package from an egg.
-      # "other" : Provide your own buildPhase and installPhase.
-      format ? "setuptools",
-
-      meta ? { },
-
-      passthru ? { },
-
-      doCheck ? true,
-
-      disabledTestPaths ? [ ],
-
-      ...
-    }@attrs:
-
-    let
-      withDistOutput = lib.elem format [
-        "pyproject"
-        "setuptools"
-        "wheel"
-      ];
-
-      name_ = name;
-
-      validatePythonMatches =
-        attrName:
-        let
-          isPythonModule =
-            drv:
-            # all pythonModules have the pythonModule attribute
-            (drv ? "pythonModule")
-            # Some pythonModules are turned in to a pythonApplication by setting the field to false
-            && (!builtins.isBool drv.pythonModule);
-          isMismatchedPython = drv: drv.pythonModule != python;
-
-          optionalLocation =
-            let
-              pos = builtins.unsafeGetAttrPos (if attrs ? "pname" then "pname" else "name") attrs;
-            in
-            lib.optionalString (pos != null) " at ${pos.file}:${toString pos.line}:${toString pos.column}";
-
-          leftPadName =
-            name: against:
-            let
-              len = lib.max (lib.stringLength name) (lib.stringLength against);
-            in
-            lib.strings.fixedWidthString len " " name;
-
-          throwMismatch =
-            drv:
-            let
-              myName = "'${namePrefix}${name}'";
-              theirName = "'${drv.name}'";
-            in
-            throw ''
-              Python version mismatch in ${myName}:
-
-              The Python derivation ${myName} depends on a Python derivation
-              named ${theirName}, but the two derivations use different versions
-              of Python:
-
-                  ${leftPadName myName theirName} uses ${python}
-                  ${leftPadName theirName myName} uses ${toString drv.pythonModule}
-
-              Possible solutions:
-
-                * If ${theirName} is a Python library, change the reference to ${theirName}
-                  in the ${attrName} of ${myName} to use a ${theirName} built from the same
-                  version of Python
-
-                * If ${theirName} is used as a tool during the build, move the reference to
-                  ${theirName} in ${myName} from ${attrName} to nativeBuildInputs
-
-                * If ${theirName} provides executables that are called at run time, pass its
-                  bin path to makeWrapperArgs:
-
-                      makeWrapperArgs = [ "--prefix PATH : ''${lib.makeBinPath [ ${lib.getName drv} ] }" ];
-
-              ${optionalLocation}
-            '';
-
-          checkDrv = drv: if (isPythonModule drv) && (isMismatchedPython drv) then throwMismatch drv else drv;
-
-        in
-        inputs: map checkDrv inputs;
-
-    in
-    {
-
-      name = namePrefix + name_;
-
-      nativeBuildInputs = [
-        python
-        wrapPython
-        ensureNewerSourcesForZipFilesHook # move to wheel installer (pip) or builder (setuptools, ...)?
-        pythonRemoveTestsDirHook
-      ]
-      ++ lib.optionals catchConflicts [
-        pythonCatchConflictsHook
-      ]
-      ++ lib.optionals removeBinBytecode [
-        pythonRemoveBinBytecodeHook
-      ]
-      ++ lib.optionals (lib.hasSuffix "zip" (attrs.src.name or "")) [
-        unzip
-      ]
-      ++ lib.optionals (format == "setuptools") [
-        setuptoolsBuildHook
-      ]
-      ++ lib.optionals (format == "pyproject") [
-        pipBuildHook
-      ]
-      ++ lib.optionals (format == "wheel") [
-        wheelUnpackHook
-      ]
-      ++ lib.optionals (format == "egg") [
-        eggUnpackHook
-        eggBuildHook
-        eggInstallHook
-      ]
-      ++ lib.optionals (format != "other") [
-        pipInstallHook
-      ]
-      ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [
-        # This is a test, however, it should be ran independent of the checkPhase and checkInputs
-        pythonImportsCheckHook
-      ]
-      ++ lib.optionals withDistOutput [
-        pythonOutputDistHook
-      ]
-      ++ nativeBuildInputs;
-
-      buildInputs = validatePythonMatches "buildInputs" (buildInputs ++ pythonPath);
-
-      propagatedBuildInputs = validatePythonMatches "propagatedBuildInputs" (
-        propagatedBuildInputs
-        ++ [
-          # we propagate python even for packages transformed with 'toPythonApplication'
-          # this pollutes the PATH but avoids rebuilds
-          # see https://github.com/NixOS/nixpkgs/issues/170887 for more context
-          python
-        ]
-      );
-
-      inherit strictDeps;
-
-      env = {
-        LANG = "${if python.stdenv.hostPlatform.isDarwin then "en_US" else "C"}.UTF-8";
-      }
-      // (attrs.env or { });
-
-      # Python packages don't have a checkPhase, only an installCheckPhase
-      doCheck = false;
-      doInstallCheck = attrs.doCheck or true;
-      nativeInstallCheckInputs = nativeCheckInputs;
-      installCheckInputs = checkInputs;
-
-      postFixup =
-        lib.optionalString (!dontWrapPythonPrograms) ''
-          wrapPythonPrograms
-        ''
-        + attrs.postFixup or "";
-
-      # Python packages built through cross-compilation are always for the host platform.
-      disallowedReferences = lib.optionals (python.stdenv.hostPlatform != python.stdenv.buildPlatform) [
-        python.pythonOnBuildForHost
-      ];
-
-      outputs = outputs ++ lib.optional withDistOutput "dist";
-
-      passthru = {
-        inherit
-          disabled
-          ;
-        updateScript =
-          let
-            filename = builtins.head (lib.splitString ":" finalAttrs.finalPackage.meta.position);
-          in
-          [
-            update-python-libraries
-            filename
-          ];
-      }
-      // passthru;
-
-      meta = {
-        # default to python's platforms
-        platforms = python.meta.platforms;
-        isBuildPythonPackage = python.meta.platforms;
-      }
-      // meta;
-    }
-    // lib.optionalAttrs (attrs ? checkPhase) {
-      # If given use the specified checkPhase, otherwise use the setup hook.
-      # Longer-term we should get rid of `checkPhase` and use `installCheckPhase`.
-      installCheckPhase = attrs.checkPhase;
-    }
-    // lib.optionalAttrs (disabledTestPaths != [ ]) {
-      disabledTestPaths = lib.escapeShellArgs disabledTestPaths;
-    };
-
-  transformDrv =
-    let
-      # Workaround to make the `lib.extendDerivation`-based disabled functionality
-      # respect `<pkg>.overrideAttrs`
-      # It doesn't cover `<pkg>.<output>.overrideAttrs`.
-      disablePythonPackage =
-        drv:
-        lib.extendDerivation (
-          drv.disabled
-          -> throw "${lib.removePrefix namePrefix drv.name} not supported for interpreter ${python.executable}"
-        ) { } drv
-        // {
-          overrideAttrs = fdrv: disablePythonPackage (drv.overrideAttrs fdrv);
-        };
-    in
-    drv: disablePythonPackage (toPythonModule drv);
-}
diff --git a/pkgs/development/misc/resholve/cpython-2.7/2.5.2-ctypes-util-find_library.patch b/pkgs/development/misc/resholve/cpython-2.7/2.5.2-ctypes-util-find_library.patch
new file mode 100644
index 000000000000..22bc0f7ced0a
--- /dev/null
+++ b/pkgs/development/misc/resholve/cpython-2.7/2.5.2-ctypes-util-find_library.patch
@@ -0,0 +1,34 @@
+--- origsrc/Lib/ctypes/util.py	2007-09-14 15:05:26.000000000 -0500
++++ src/Lib/ctypes/util.py	2008-11-25 17:54:47.319296200 -0600
+@@ -41,6 +41,20 @@
+                 continue
+         return None
+ 
++elif sys.platform == "cygwin":
++    def find_library(name):
++        for libdir in ['/usr/lib', '/usr/local/lib']:
++            for libext in ['lib%s.dll.a' % name, 'lib%s.a' % name]:
++                implib = os.path.join(libdir, libext)
++                if not os.path.exists(implib):
++                    continue
++                cmd = "dlltool -I " + implib + " 2>/dev/null"
++                res = os.popen(cmd).read().replace("\n","")
++                if not res:
++                    continue
++                return res
++        return None
++
+ elif os.name == "posix":
+     # Andreas Degert's find functions, using gcc, /sbin/ldconfig, objdump
+     import re, tempfile, errno
+@@ -157,6 +173,10 @@
+             print cdll.LoadLibrary("libcrypto.dylib")
+             print cdll.LoadLibrary("libSystem.dylib")
+             print cdll.LoadLibrary("System.framework/System")
++        elif sys.platform == "cygwin":
++            print cdll.LoadLibrary("cygbz2-1.dll") 
++            print find_library("crypt")
++            print cdll.LoadLibrary("cygcrypt-0.dll") 
+         else:
+             print cdll.LoadLibrary("libm.so")
+             print cdll.LoadLibrary("libcrypt.so")
diff --git a/pkgs/development/misc/resholve/cpython-2.7/2.5.2-tkinter-x11.patch b/pkgs/development/misc/resholve/cpython-2.7/2.5.2-tkinter-x11.patch
new file mode 100644
index 000000000000..28b6dafc3f15
--- /dev/null
+++ b/pkgs/development/misc/resholve/cpython-2.7/2.5.2-tkinter-x11.patch
@@ -0,0 +1,27 @@
+--- origsrc/setup.py	2008-02-04 17:41:02.000000000 -0600
++++ src/setup.py	2008-07-02 02:11:28.671875000 -0500
+@@ -1277,12 +1279,6 @@
+             include_dirs.append('/usr/X11/include')
+             added_lib_dirs.append('/usr/X11/lib')
+ 
+-        # If Cygwin, then verify that X is installed before proceeding
+-        if host_platform == 'cygwin':
+-            x11_inc = find_file('X11/Xlib.h', [], include_dirs)
+-            if x11_inc is None:
+-                return
+-
+         # Check for BLT extension
+         if self.compiler.find_library_file(lib_dirs + added_lib_dirs,
+                                            'BLT8.0'):
+@@ -1300,9 +1296,8 @@
+         if host_platform in ['aix3', 'aix4']:
+             libs.append('ld')
+ 
+-        # Finally, link with the X11 libraries (not appropriate on cygwin)
+-        if host_platform != "cygwin":
+-            libs.append('X11')
++        # Finally, link with the X11 libraries
++        libs.append('X11')
+ 
+         ext = Extension('_tkinter', ['_tkinter.c', 'tkappinit.c'],
+                         define_macros=[('WITH_APPINIT', 1)] + defs,
diff --git a/pkgs/development/misc/resholve/cpython-2.7/2.6.2-ssl-threads.patch b/pkgs/development/misc/resholve/cpython-2.7/2.6.2-ssl-threads.patch
new file mode 100644
index 000000000000..bef137efda7b
--- /dev/null
+++ b/pkgs/development/misc/resholve/cpython-2.7/2.6.2-ssl-threads.patch
@@ -0,0 +1,13 @@
+--- origsrc/Modules/_ssl.c	2009-01-26 10:55:41.000000000 -0600
++++ src/Modules/_ssl.c	2009-08-20 00:04:59.346816700 -0500
+@@ -15,6 +15,10 @@
+ 
+ #include "Python.h"
+ 
++#ifdef __CYGWIN__
++#undef WITH_THREAD
++#endif
++
+ #ifdef WITH_THREAD
+ #include "pythread.h"
+ #define PySSL_BEGIN_ALLOW_THREADS { \
diff --git a/pkgs/development/misc/resholve/cpython-2.7/2.6.5-FD_SETSIZE.patch b/pkgs/development/misc/resholve/cpython-2.7/2.6.5-FD_SETSIZE.patch
new file mode 100644
index 000000000000..d1dae8c47dc1
--- /dev/null
+++ b/pkgs/development/misc/resholve/cpython-2.7/2.6.5-FD_SETSIZE.patch
@@ -0,0 +1,41 @@
+--- Python-2.6.5.orig/Modules/selectmodule.c	2012-02-02 22:35:21.835125000 -0500
++++ Python-2.6.5/Modules/selectmodule.c	2012-02-02 22:41:41.210125000 -0500
+@@ -6,6 +6,21 @@
+    >= 0.
+ */
+ 
++/* Windows #defines FD_SETSIZE to 64 if FD_SETSIZE isn't already defined.
++   64 is too small (too many people have bumped into that limit).
++   Here we boost it.
++
++   Cygwin also defines FD_SETSIZE to 64, so also increase the limit on
++   Cygwin.  We must do this before sys/types.h is included, which otherwise
++   sets FD_SETSIZE to the default.
++
++   Users who want even more than the boosted limit should #define
++   FD_SETSIZE higher before this; e.g., via compiler /D switch.
++*/
++#if (defined(MS_WINDOWS) || defined(__CYGWIN__)) && !defined(FD_SETSIZE)
++#define FD_SETSIZE 512
++#endif
++
+ #include "Python.h"
+ #include <structmember.h>
+ 
+@@ -16,16 +31,6 @@
+ #undef HAVE_BROKEN_POLL
+ #endif
+ 
+-/* Windows #defines FD_SETSIZE to 64 if FD_SETSIZE isn't already defined.
+-   64 is too small (too many people have bumped into that limit).
+-   Here we boost it.
+-   Users who want even more than the boosted limit should #define
+-   FD_SETSIZE higher before this; e.g., via compiler /D switch.
+-*/
+-#if defined(MS_WINDOWS) && !defined(FD_SETSIZE)
+-#define FD_SETSIZE 512
+-#endif
+-
+ #if defined(HAVE_POLL_H)
+ #include <poll.h>
+ #elif defined(HAVE_SYS_POLL_H)
diff --git a/pkgs/development/misc/resholve/cpython-2.7/2.6.5-export-PySignal_SetWakeupFd.patch b/pkgs/development/misc/resholve/cpython-2.7/2.6.5-export-PySignal_SetWakeupFd.patch
new file mode 100644
index 000000000000..ea696978236a
--- /dev/null
+++ b/pkgs/development/misc/resholve/cpython-2.7/2.6.5-export-PySignal_SetWakeupFd.patch
@@ -0,0 +1,11 @@
+--- origsrc/Include/pyerrors.h	2008-06-08 23:58:54.000000000 -0500
++++ src/Include/pyerrors.h	2010-05-12 04:19:31.535297200 -0500
+@@ -232,7 +232,7 @@ PyAPI_FUNC(int) PyErr_CheckSignals(void)
+ PyAPI_FUNC(void) PyErr_SetInterrupt(void);
+ 
+ /* In signalmodule.c */
+-int PySignal_SetWakeupFd(int fd);
++PyAPI_FUNC(int) PySignal_SetWakeupFd(int fd);
+ 
+ /* Support for adding program text to SyntaxErrors */
+ PyAPI_FUNC(void) PyErr_SyntaxLocation(const char *, int);
diff --git a/pkgs/development/misc/resholve/cpython-2.7/2.6.5-ncurses-abi6.patch b/pkgs/development/misc/resholve/cpython-2.7/2.6.5-ncurses-abi6.patch
new file mode 100644
index 000000000000..e1cf5ad4bbf9
--- /dev/null
+++ b/pkgs/development/misc/resholve/cpython-2.7/2.6.5-ncurses-abi6.patch
@@ -0,0 +1,16 @@
+--- origsrc/Include/py_curses.h	2009-09-06 16:23:05.000000000 -0500
++++ src/Include/py_curses.h	2010-04-14 15:21:23.008971400 -0500
+@@ -17,6 +17,13 @@
+ #define NCURSES_OPAQUE 0
+ #endif /* __APPLE__ */
+ 
++#ifdef __CYGWIN__
++/* the following define is necessary for Cygwin; without it, the
++   Cygwin-supplied ncurses.h sets NCURSES_OPAQUE to 1, and then Python
++   can't get at the WINDOW flags field. */
++#define NCURSES_INTERNALS
++#endif /* __CYGWIN__ */
++
+ #ifdef __FreeBSD__
+ /*
+ ** On FreeBSD, [n]curses.h and stdlib.h/wchar.h use different guards
diff --git a/pkgs/development/misc/resholve/cpython-2.7/2.7.3-dbm.patch b/pkgs/development/misc/resholve/cpython-2.7/2.7.3-dbm.patch
new file mode 100644
index 000000000000..bfaeb37c287d
--- /dev/null
+++ b/pkgs/development/misc/resholve/cpython-2.7/2.7.3-dbm.patch
@@ -0,0 +1,27 @@
+--- origsrc/setup.py.orig	2012-11-27 10:20:47.442395900 -0500
++++ src/setup.py	2012-11-27 10:53:15.583020900 -0500
+@@ -1141,7 +1141,7 @@
+ 
+         dbm_order = ['gdbm']
+         # The standard Unix dbm module:
+-        if host_platform not in ['cygwin']:
++        if host_platform not in ['win32']:
+             config_args = [arg.strip("'")
+                            for arg in sysconfig.get_config_var("CONFIG_ARGS").split()]
+             dbm_args = [arg for arg in config_args
+@@ -1192,6 +1192,15 @@
+                                     ],
+                                 libraries = gdbm_libs)
+                             break
++                        if find_file("ndbm.h", inc_dirs, []) is not None:
++                            print("building dbm using gdbm")
++                            dbmext = Extension(
++                                'dbm', ['dbmmodule.c'],
++                                define_macros=[
++                                    ('HAVE_NDBM_H', None),
++                                    ],
++                                libraries = gdbm_libs)
++                            break
+                 elif cand == "bdb":
+                     if db_incs is not None:
+                         print "building dbm using bdb"
diff --git a/pkgs/development/misc/resholve/cpython-2.7/2.7.3-dylib.patch b/pkgs/development/misc/resholve/cpython-2.7/2.7.3-dylib.patch
new file mode 100644
index 000000000000..6e1fc8b53e83
--- /dev/null
+++ b/pkgs/development/misc/resholve/cpython-2.7/2.7.3-dylib.patch
@@ -0,0 +1,10 @@
+--- origsrc/Lib/distutils/unixccompiler.py.orig	2012-11-27 07:44:15.409993500 -0500
++++ src/Lib/distutils/unixccompiler.py	2012-11-27 08:09:57.801770900 -0500
+@@ -141,6 +141,7 @@
+     static_lib_format = shared_lib_format = dylib_lib_format = "lib%s%s"
+     if sys.platform == "cygwin":
+         exe_extension = ".exe"
++        dylib_lib_extension = ".dll.a"
+ 
+     def preprocess(self, source,
+                    output_file=None, macros=None, include_dirs=None,
diff --git a/pkgs/development/misc/resholve/cpython-2.7/2.7.3-getpath-exe-extension.patch b/pkgs/development/misc/resholve/cpython-2.7/2.7.3-getpath-exe-extension.patch
new file mode 100644
index 000000000000..68f6921ba6aa
--- /dev/null
+++ b/pkgs/development/misc/resholve/cpython-2.7/2.7.3-getpath-exe-extension.patch
@@ -0,0 +1,31 @@
+--- origsrc/Modules/getpath.c.orig	2012-11-27 12:07:56.098645900 -0500
++++ src/Modules/getpath.c	2012-11-27 12:10:11.254895900 -0500
+@@ -436,6 +436,28 @@
+                         if (isxfile(progpath))
+                                 break;
+ 
++#ifdef __CYGWIN__
++                        /*
++                         * Cygwin automatically removes the ".exe" extension from argv[0]
++                         * to make programs feel like they are in a more Unix-like
++                         * environment.  Unfortunately, this can make it problemmatic for
++                         * Cygwin to distinguish between a directory and an executable with
++                         * the same name excluding the ".exe" extension.  For example, the
++                         * Cygwin Python build directory has a "Python" directory and a
++                         * "python.exe" executable.  This causes isxfile() to erroneously
++                         * return false.  If isdir() returns true and there is enough space
++                         * to append the ".exe" extension, then we try again with the
++                         * extension appended.
++                         */
++#define EXE ".exe"
++                        if (isdir(progpath) && strlen(progpath) + strlen(EXE) <= MAXPATHLEN)
++                        {
++                            strcat(progpath, EXE);
++                            if (isxfile(progpath))
++                                break;
++                        }
++#endif /* __CYGWIN__ */
++
+                         if (!delim) {
+                                 progpath[0] = '\0';
+                                 break;
diff --git a/pkgs/development/misc/resholve/cpython-2.7/2.7.3-no-libm.patch b/pkgs/development/misc/resholve/cpython-2.7/2.7.3-no-libm.patch
new file mode 100644
index 000000000000..55281db6768f
--- /dev/null
+++ b/pkgs/development/misc/resholve/cpython-2.7/2.7.3-no-libm.patch
@@ -0,0 +1,11 @@
+--- origsrc/setup.py.orig	2012-11-27 09:28:34.051770900 -0500
++++ src/setup.py	2012-11-27 09:28:47.239270900 -0500
+@@ -470,7 +470,7 @@
+ 
+         # Check for MacOS X, which doesn't need libm.a at all
+         math_libs = ['m']
+-        if host_platform in ['darwin', 'beos']:
++        if host_platform in ['darwin', 'beos', 'cygwin']:
+             math_libs = []
+ 
+         # XXX Omitted modules: gl, pure, dl, SGI-specific modules
diff --git a/pkgs/development/misc/resholve/cpython-2.7/atomic_pyc.patch b/pkgs/development/misc/resholve/cpython-2.7/atomic_pyc.patch
new file mode 100644
index 000000000000..06d3718d4993
--- /dev/null
+++ b/pkgs/development/misc/resholve/cpython-2.7/atomic_pyc.patch
@@ -0,0 +1,116 @@
+diff --git a/Lib/py_compile.py b/Lib/py_compile.py
+index 978da73d74..3559eb95ca 100644
+--- a/Lib/py_compile.py
++++ b/Lib/py_compile.py
+@@ -120,16 +120,27 @@ def compile(file, cfile=None, dfile=None, doraise=False):
+             return
+     if cfile is None:
+         cfile = file + (__debug__ and 'c' or 'o')
+-    with open(cfile, 'wb') as fc:
+-        fc.write('\0\0\0\0')
+-        if "DETERMINISTIC_BUILD" in os.environ:
++    # Atomically write the pyc/pyo file.  Issue #13146.
++    # id() is used to generate a pseudo-random filename.
++    path_tmp = '{}.{}'.format(cfile, id(cfile))
++    try:
++        with open(path_tmp, 'wb') as fc:
+             fc.write('\0\0\0\0')
+-        else:
+-            wr_long(fc, timestamp)
+-        marshal.dump(codeobject, fc)
+-        fc.flush()
+-        fc.seek(0, 0)
+-        fc.write(MAGIC)
++            if "DETERMINISTIC_BUILD" in os.environ:
++                fc.write('\0\0\0\0')
++            else:
++                wr_long(fc, timestamp)
++            marshal.dump(codeobject, fc)
++            fc.flush()
++            fc.seek(0, 0)
++            fc.write(MAGIC)
++        os.rename(path_tmp, cfile)
++    except OSError:
++        try:
++            os.unlink(path_tmp)
++        except OSError:
++            pass
++        raise
+ 
+ def main(args=None):
+     """Compile several source files.
+diff --git a/Python/import.c b/Python/import.c
+index 1e31d79279..f78a1efcf0 100644
+--- a/Python/import.c
++++ b/Python/import.c
+@@ -951,6 +951,8 @@ static void
+ write_compiled_module(PyCodeObject *co, char *cpathname, struct stat *srcstat, time_t mtime)
+ {
+     FILE *fp;
++    size_t cpathname_len;
++    char *cpathname_tmp;
+ #ifdef MS_WINDOWS   /* since Windows uses different permissions  */
+     mode_t mode = srcstat->st_mode & ~S_IEXEC;
+     /* Issue #6074: We ensure user write access, so we can delete it later
+@@ -963,11 +965,28 @@ write_compiled_module(PyCodeObject *co, char *cpathname, struct stat *srcstat, t
+     mode_t mode = srcstat->st_mode & ~S_IXUSR & ~S_IXGRP & ~S_IXOTH;
+ #endif
+ 
++#ifdef MS_WINDOWS
+     fp = open_exclusive(cpathname, mode);
++#else
++    /* Under POSIX, we first write to a tmp file and then take advantage
++       of atomic renaming. */
++    cpathname_len = strlen(cpathname);
++    cpathname_tmp = PyMem_MALLOC(cpathname_len + 5);
++    if (cpathname_tmp == NULL) {
++        PyErr_Clear();
++        return;
++    }
++    memcpy(cpathname_tmp, cpathname, cpathname_len);
++    memcpy(cpathname_tmp + cpathname_len, ".tmp", 5);
++    fp = open_exclusive(cpathname_tmp, mode);
++#endif
+     if (fp == NULL) {
+         if (Py_VerboseFlag)
+             PySys_WriteStderr(
+                 "# can't create %s\n", cpathname);
++#ifndef MS_WINDOWS
++        PyMem_FREE(cpathname_tmp);
++#endif
+         return;
+     }
+     PyMarshal_WriteLongToFile(pyc_magic, fp, Py_MARSHAL_VERSION);
+@@ -979,7 +998,12 @@ write_compiled_module(PyCodeObject *co, char *cpathname, struct stat *srcstat, t
+             PySys_WriteStderr("# can't write %s\n", cpathname);
+         /* Don't keep partial file */
+         fclose(fp);
++#ifdef MS_WINDOWS
+         (void) unlink(cpathname);
++#else
++        (void) unlink(cpathname_tmp);
++        PyMem_FREE(cpathname_tmp);
++#endif
+         return;
+     }
+     /* Now write the true mtime (as a 32-bit field) */
+@@ -989,6 +1013,19 @@ write_compiled_module(PyCodeObject *co, char *cpathname, struct stat *srcstat, t
+         PyMarshal_WriteLongToFile((long)mtime, fp, Py_MARSHAL_VERSION);
+         fflush(fp);
+     }
++    /* Under POSIX, do an atomic rename */
++#ifndef MS_WINDOWS
++    if (rename(cpathname_tmp, cpathname)) {
++        if (Py_VerboseFlag)
++            PySys_WriteStderr("# can't write %s\n", cpathname);
++        /* Don't keep tmp file */
++        fclose(fp);
++        (void) unlink(cpathname_tmp);
++        PyMem_FREE(cpathname_tmp);
++        return;
++    }
++    PyMem_FREE(cpathname_tmp);
++#endif
+     fclose(fp);
+     if (Py_VerboseFlag)
+         PySys_WriteStderr("# wrote %s\n", cpathname);
diff --git a/pkgs/development/misc/resholve/cpython-2.7/cross-compile.patch b/pkgs/development/misc/resholve/cpython-2.7/cross-compile.patch
new file mode 100644
index 000000000000..c83b56437a49
--- /dev/null
+++ b/pkgs/development/misc/resholve/cpython-2.7/cross-compile.patch
@@ -0,0 +1,32 @@
+--- ./setup.py.orig	2018-04-29 15:47:33.000000000 -0700
++++ ./setup.py	2018-11-11 09:41:58.097682221 -0800
+@@ -458,8 +458,6 @@
+         if not cross_compiling:
+             add_dir_to_list(self.compiler.library_dirs, '/usr/local/lib')
+             add_dir_to_list(self.compiler.include_dirs, '/usr/local/include')
+-        if cross_compiling:
+-            self.add_gcc_paths()
+         self.add_multiarch_paths()
+ 
+         # Add paths specified in the environment variables LDFLAGS and
+@@ -517,7 +515,10 @@
+         # be assumed that no additional -I,-L directives are needed.
+         inc_dirs = self.compiler.include_dirs[:]
+         lib_dirs = self.compiler.library_dirs[:]
+-        if not cross_compiling:
++        if cross_compiling:
++            inc_dirs = []
++            lib_dirs = []
++        else:
+             for d in (
+                 '/usr/include',
+                 ):
+@@ -582,6 +584,8 @@ class PyBuildExt(build_ext):
+         # Some modules that are normally always on:
+         #exts.append( Extension('_weakref', ['_weakref.c']) )
+ 
++        self.compiler.library_dirs = lib_dirs + [ '.' ]
++
+         # array objects
+         exts.append( Extension('array', ['arraymodule.c']) )
+ 
diff --git a/pkgs/development/misc/resholve/cpython-2.7/default.nix b/pkgs/development/misc/resholve/cpython-2.7/default.nix
new file mode 100644
index 000000000000..e68c988ca0b4
--- /dev/null
+++ b/pkgs/development/misc/resholve/cpython-2.7/default.nix
@@ -0,0 +1,430 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  bzip2,
+  expat,
+  libffi,
+  gdbm,
+  db,
+  ncurses,
+  openssl,
+  readline,
+  sqlite,
+  tcl ? null,
+  tk ? null,
+  tclPackages,
+  libx11 ? null,
+  x11Support ? false,
+  zlib,
+  self,
+  coreutils,
+  autoreconfHook,
+  python-setup-hook,
+  # Some proprietary libs assume UCS2 unicode, especially on darwin :(
+  ucsEncoding ? 4,
+  # For the Python package set
+  packageOverrides ? (self: super: { }),
+  pkgsBuildBuild,
+  pkgsBuildHost,
+  pkgsBuildTarget,
+  pkgsHostHost,
+  pkgsTargetTarget,
+  sourceVersion,
+  hash,
+  passthruFun,
+  static ? stdenv.hostPlatform.isStatic,
+  stripBytecode ? reproducibleBuild,
+  rebuildBytecode ? true,
+  reproducibleBuild ? false,
+  enableOptimizations ? false,
+  strip2to3 ? false,
+  stripConfig ? false,
+  stripIdlelib ? false,
+  stripTests ? false,
+  pythonAttr ? "python${sourceVersion.major}${sourceVersion.minor}",
+}:
+
+assert x11Support -> tcl != null && tk != null && libx11 != null;
+
+assert lib.assertMsg (enableOptimizations -> (!stdenv.cc.isClang))
+  "Optimizations with clang are not supported. configure: error: llvm-profdata is required for a --enable-optimizations build but could not be found.";
+
+assert lib.assertMsg (
+  reproducibleBuild -> stripBytecode
+) "Deterministic builds require stripping bytecode.";
+
+assert lib.assertMsg (
+  reproducibleBuild -> (!enableOptimizations)
+) "Deterministic builds are not achieved when optimizations are enabled.";
+
+assert lib.assertMsg (
+  reproducibleBuild -> (!rebuildBytecode)
+) "Deterministic builds are not achieved when (default unoptimized) bytecode is created.";
+
+let
+  buildPackages = pkgsBuildHost;
+  inherit (passthru) pythonOnBuildForHost;
+
+  pythonOnBuildForHostInterpreter =
+    if stdenv.hostPlatform == stdenv.buildPlatform then
+      "$out/bin/python"
+    else
+      pythonOnBuildForHost.interpreter;
+
+  passthru =
+    passthruFun rec {
+      inherit self sourceVersion packageOverrides;
+      implementation = "cpython";
+      libPrefix = "python${pythonVersion}";
+      executable = libPrefix;
+      pythonVersion = with sourceVersion; "${major}.${minor}";
+      sitePackages = "lib/${libPrefix}/site-packages";
+      inherit hasDistutilsCxxPatch pythonAttr;
+      pythonOnBuildForBuild = pkgsBuildBuild.${pythonAttr};
+      pythonOnBuildForHost = pkgsBuildHost.${pythonAttr};
+      pythonOnBuildForTarget = pkgsBuildTarget.${pythonAttr};
+      pythonOnHostForHost = pkgsHostHost.${pythonAttr};
+      pythonOnTargetForTarget = pkgsTargetTarget.${pythonAttr} or { };
+      pythonABITags = [
+        "none"
+        "cp${sourceVersion.major}${sourceVersion.minor}"
+      ];
+    }
+    // {
+      inherit ucsEncoding;
+    };
+
+  version = with sourceVersion; "${major}.${minor}.${patch}${suffix}";
+
+  # ActiveState is a fork of cpython that includes fixes for security
+  # issues after its EOL
+  src = fetchFromGitHub {
+    owner = "ActiveState";
+    repo = "cpython";
+    rev = "v${version}";
+    inherit hash;
+  };
+
+  hasDistutilsCxxPatch = !(stdenv.cc.isGNU or false);
+  patches = [
+    # Look in C_INCLUDE_PATH and LIBRARY_PATH for stuff.
+    ./search-path.patch
+
+    # Python recompiles a Python if the mtime stored *in* the
+    # pyc/pyo file differs from the mtime of the source file.  This
+    # doesn't work in Nix because Nix changes the mtime of files in
+    # the Nix store to 1.  So treat that as a special case.
+    ./nix-store-mtime.patch
+
+    # patch python to put zero timestamp into pyc
+    # if DETERMINISTIC_BUILD env var is set
+    ./deterministic-build.patch
+
+    # Fix python bug #27177 (https://bugs.python.org/issue27177)
+    # The issue is that `match.group` only recognizes python integers
+    # instead of everything that has `__index__`.
+    # This bug was fixed upstream, but not backported to 2.7
+    (fetchpatch {
+      name = "re_match_index.patch";
+      url = "https://bugs.python.org/file43084/re_match_index.patch";
+      sha256 = "0l9rw6r5r90iybdkp3hhl2pf0h0s1izc68h5d3ywrm92pq32wz57";
+    })
+
+    # Fix race-condition during pyc creation. Has a slight backwards
+    # incompatible effect: pyc symlinks will now be overridden
+    # (https://bugs.python.org/issue17222). Included in python >= 3.4,
+    # backported in debian since 2013.
+    # https://bugs.python.org/issue13146
+    ./atomic_pyc.patch
+
+    # Backport from CPython 3.8 of a good list of tests to run for PGO.
+    ./profile-task.patch
+
+    # The workaround is for unittests on Win64, which we don't support.
+    # It does break aarch64-darwin, which we do support. See:
+    # * https://bugs.python.org/issue35523
+    # * https://github.com/python/cpython/commit/e6b247c8e524
+    ./no-win64-workaround.patch
+
+    # fix openssl detection by reverting irrelevant change for us, to enable hashlib which is required by pip
+    (fetchpatch {
+      url = "https://github.com/ActiveState/cpython/pull/35/commits/20ea5b46aaf1e7bdf9d6905ba8bece2cc73b05b0.patch";
+      revert = true;
+      hash = "sha256-Lp5fGlcfJJ6p6vKmcLckJiAA2AZz4prjFE0aMEJxotw=";
+    })
+  ]
+  ++ lib.optionals (x11Support && stdenv.hostPlatform.isDarwin) [
+    ./use-correct-tcl-tk-on-darwin.patch
+
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+
+    # Disable the use of ldconfig in ctypes.util.find_library (since
+    # ldconfig doesn't work on NixOS), and don't use
+    # ctypes.util.find_library during the loading of the uuid module
+    # (since it will do a futile invocation of gcc (!) to find
+    # libuuid, slowing down program startup a lot).
+    ./no-ldconfig.patch
+
+    # Fix ctypes.util.find_library with gcc10.
+    ./find_library-gcc10.patch
+
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isCygwin [
+    ./2.5.2-ctypes-util-find_library.patch
+    ./2.5.2-tkinter-x11.patch
+    ./2.6.2-ssl-threads.patch
+    ./2.6.5-export-PySignal_SetWakeupFd.patch
+    ./2.6.5-FD_SETSIZE.patch
+    ./2.6.5-ncurses-abi6.patch
+    ./2.7.3-dbm.patch
+    ./2.7.3-dylib.patch
+    ./2.7.3-getpath-exe-extension.patch
+    ./2.7.3-no-libm.patch
+  ]
+  ++ lib.optionals hasDistutilsCxxPatch [
+
+    # Patch from http://bugs.python.org/issue1222585 adapted to work with
+    # `patch -p1' and with a last hunk removed
+    # Upstream distutils is calling C compiler to compile C++ code, which
+    # only works for GCC and Apple Clang. This makes distutils to call C++
+    # compiler when needed.
+    ./python-2.7-distutils-C++.patch
+  ]
+  ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+    ./cross-compile.patch
+  ];
+
+  preConfigure = ''
+    # Purity.
+    for i in /usr /sw /opt /pkg; do
+      substituteInPlace ./setup.py --replace $i /no-such-path
+    done
+  ''
+  + lib.optionalString (stdenv ? cc && stdenv.cc.libc != null) ''
+    for i in Lib/plat-*/regen; do
+      substituteInPlace $i --replace /usr/include/ ${stdenv.cc.libc}/include/
+    done
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace configure --replace '`/usr/bin/arch`' '"i386"'
+    substituteInPlace Lib/multiprocessing/__init__.py \
+      --replace 'os.popen(comm)' 'os.popen("${coreutils}/bin/nproc")'
+  '';
+
+  configureFlags =
+    lib.optionals enableOptimizations [
+      "--enable-optimizations"
+    ]
+    ++ lib.optionals (!static) [
+      "--enable-shared"
+    ]
+    ++ [
+      "--with-threads"
+      "--with-system-ffi"
+      "--with-system-expat"
+      "--enable-unicode=ucs${toString ucsEncoding}"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isCygwin [
+      "ac_cv_func_bind_textdomain_codeset=yes"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      "--disable-toolbox-glue"
+    ]
+    ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+      "PYTHON_FOR_BUILD=${lib.getBin buildPackages.python27}/bin/python"
+      "ac_cv_buggy_getaddrinfo=no"
+      # Assume little-endian IEEE 754 floating point when cross compiling
+      "ac_cv_little_endian_double=yes"
+      "ac_cv_big_endian_double=no"
+      "ac_cv_mixed_endian_double=no"
+      "ac_cv_x87_double_rounding=yes"
+      "ac_cv_tanh_preserves_zero_sign=yes"
+      # Generally assume that things are present and work
+      "ac_cv_posix_semaphores_enabled=yes"
+      "ac_cv_broken_sem_getvalue=no"
+      "ac_cv_wchar_t_signed=yes"
+      "ac_cv_rshift_extends_sign=yes"
+      "ac_cv_broken_nice=no"
+      "ac_cv_broken_poll=no"
+      "ac_cv_working_tzset=yes"
+      "ac_cv_have_long_long_format=yes"
+      "ac_cv_have_size_t_format=yes"
+      "ac_cv_computed_gotos=yes"
+      "ac_cv_file__dev_ptmx=yes"
+      "ac_cv_file__dev_ptc=yes"
+    ]
+    # Never even try to use lchmod on linux,
+    # don't rely on detecting glibc-isms.
+    ++ lib.optional stdenv.hostPlatform.isLinux "ac_cv_func_lchmod=no"
+    ++ lib.optional static "LDFLAGS=-static";
+
+  strictDeps = true;
+  buildInputs =
+    lib.optional (stdenv ? cc && stdenv.cc.libc != null) stdenv.cc.libc
+    ++ [
+      bzip2
+      openssl
+      zlib
+      libffi
+      expat
+      db
+      gdbm
+      ncurses
+      sqlite
+      readline
+    ]
+    ++ lib.optionals x11Support [
+      tcl
+      tk
+      libx11
+    ];
+  nativeBuildInputs = [
+    autoreconfHook
+  ]
+  ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+    buildPackages.stdenv.cc
+    buildPackages.python27
+  ];
+
+  mkPaths = paths: {
+    C_INCLUDE_PATH = lib.makeSearchPathOutput "dev" "include" paths;
+    LIBRARY_PATH = lib.makeLibraryPath paths;
+  };
+
+  # Python 2.7 needs this
+  crossCompileEnv = lib.optionalAttrs (stdenv.hostPlatform != stdenv.buildPlatform) {
+    env._PYTHON_HOST_PLATFORM = stdenv.hostPlatform.config;
+  };
+
+  # Build the basic Python interpreter without modules that have
+  # external dependencies.
+
+in
+with passthru;
+stdenv.mkDerivation (
+  {
+    pname = "python";
+    inherit version;
+
+    inherit
+      src
+      patches
+      buildInputs
+      nativeBuildInputs
+      preConfigure
+      configureFlags
+      ;
+
+    env = {
+      LDFLAGS = lib.optionalString (!stdenv.hostPlatform.isDarwin) "-lgcc_s";
+      inherit (mkPaths buildInputs) C_INCLUDE_PATH LIBRARY_PATH;
+      NIX_CFLAGS_COMPILE =
+        lib.optionalString (stdenv.targetPlatform.system == "x86_64-darwin") "-msse2"
+        + lib.optionalString stdenv.hostPlatform.isMusl " -DTHREAD_STACK_SIZE=0x100000"
+        + " -std=gnu17";
+      DETERMINISTIC_BUILD = 1;
+    };
+
+    setupHook = python-setup-hook sitePackages;
+
+    postPatch = lib.optionalString (x11Support && ((tclPackages.tix or null) != null)) ''
+      substituteInPlace "Lib/lib-tk/Tix.py" --replace "os.environ.get('TIX_LIBRARY')" "os.environ.get('TIX_LIBRARY') or '${tclPackages.tix}/lib'"
+    '';
+
+    postInstall = ''
+      # needed for some packages, especially packages that backport
+      # functionality to 2.x from 3.x
+      for item in $out/lib/${libPrefix}/test/*; do
+        if [[ "$item" != */test_support.py*
+           && "$item" != */test/support
+           && "$item" != */test/regrtest.py* ]]; then
+          rm -rf "$item"
+        else
+          echo $item
+        fi
+      done
+      touch $out/lib/${libPrefix}/test/__init__.py
+      ln -s $out/lib/${libPrefix}/pdb.py $out/bin/pdb
+      ln -s $out/lib/${libPrefix}/pdb.py $out/bin/pdb${sourceVersion.major}.${sourceVersion.minor}
+      ln -s $out/share/man/man1/{python2.7.1.gz,python.1.gz}
+
+      rm "$out"/lib/python*/plat-*/regen # refers to glibc.dev
+
+      # Determinism: Windows installers were not deterministic.
+      # We're also not interested in building Windows installers.
+      find "$out" -name 'wininst*.exe' | xargs -r rm -f
+    ''
+    + lib.optionalString stripBytecode ''
+      # Determinism: deterministic bytecode
+      # First we delete all old bytecode.
+      find $out -name "*.pyc" -delete
+    ''
+    + lib.optionalString rebuildBytecode ''
+      # We build 3 levels of optimized bytecode. Note the default level, without optimizations,
+      # is not reproducible yet. https://bugs.python.org/issue29708
+      # Not creating bytecode will result in a large performance loss however, so we do build it.
+      find $out -name "*.py" | ${pythonOnBuildForHostInterpreter} -m compileall -q -f -x "lib2to3" -i -
+      find $out -name "*.py" | ${pythonOnBuildForHostInterpreter} -O  -m compileall -q -f -x "lib2to3" -i -
+      find $out -name "*.py" | ${pythonOnBuildForHostInterpreter} -OO -m compileall -q -f -x "lib2to3" -i -
+    ''
+    + lib.optionalString stdenv.hostPlatform.isCygwin ''
+      cp libpython2.7.dll.a $out/lib
+    '';
+
+    inherit passthru;
+
+    postFixup = ''
+      # Include a sitecustomize.py file. Note it causes an error when it's in postInstall with 2.7.
+      cp ${../../../interpreters/python/sitecustomize.py} $out/${sitePackages}/sitecustomize.py
+    ''
+    + lib.optionalString strip2to3 ''
+      rm -R $out/bin/2to3 $out/lib/python*/lib2to3
+    ''
+    + lib.optionalString stripConfig ''
+      rm -R $out/bin/python*-config $out/lib/python*/config*
+    ''
+    + lib.optionalString stripIdlelib ''
+      # Strip IDLE
+      rm -R $out/bin/idle* $out/lib/python*/idlelib
+    ''
+    + lib.optionalString stripTests ''
+      # Strip tests
+      rm -R $out/lib/python*/test $out/lib/python*/**/test{,s}
+    '';
+
+    enableParallelBuilding = true;
+
+    doCheck = false; # expensive, and fails
+
+    __structuredAttrs = true;
+
+    meta = {
+      homepage = "http://python.org";
+      description = "High-level dynamically-typed programming language";
+      longDescription = ''
+        Python is a remarkably powerful dynamic programming language that
+        is used in a wide variety of application domains. Some of its key
+        distinguishing features include: clear, readable syntax; strong
+        introspection capabilities; intuitive object orientation; natural
+        expression of procedural code; full modularity, supporting
+        hierarchical packages; exception-based error handling; and very
+        high level dynamic data types.
+      '';
+      license = lib.licenses.psfl;
+      platforms = lib.platforms.all;
+      knownVulnerabilities = [
+        "Python 2.7 has reached its end of life after 2020-01-01. See https://www.python.org/doc/sunset-python-2/."
+        # Quote: That means that we will not improve it anymore after that day,
+        # even if someone finds a security problem in it. You should upgrade to
+        # Python 3 as soon as you can. [..] So, in 2008, we announced that we
+        # would sunset Python 2 in 2015, and asked people to upgrade before
+        # then. Some did, but many did not. So, in 2014, we extended that
+        # sunset till 2020.
+      ];
+    };
+  }
+  // crossCompileEnv
+)
diff --git a/pkgs/development/misc/resholve/cpython-2.7/deterministic-build.patch b/pkgs/development/misc/resholve/cpython-2.7/deterministic-build.patch
new file mode 100644
index 000000000000..98d9d339fa11
--- /dev/null
+++ b/pkgs/development/misc/resholve/cpython-2.7/deterministic-build.patch
@@ -0,0 +1,36 @@
+diff -ur orig/Lib/py_compile.py new/Lib/py_compile.py
+--- orig/Lib/py_compile.py
++++ new/Lib/py_compile.py
+@@ -122,7 +122,10 @@
+         cfile = file + (__debug__ and 'c' or 'o')
+     with open(cfile, 'wb') as fc:
+         fc.write('\0\0\0\0')
+-        wr_long(fc, timestamp)
++        if "DETERMINISTIC_BUILD" in os.environ:
++            fc.write('\0\0\0\0')
++        else:
++            wr_long(fc, timestamp)
+         marshal.dump(codeobject, fc)
+         fc.flush()
+         fc.seek(0, 0)
+diff -ur orig/Python/import.c new/Python/import.c
+--- orig/Python/import.c
++++ new/Python/import.c
+@@ -939,10 +939,12 @@
+         return;
+     }
+     /* Now write the true mtime (as a 32-bit field) */
+-    fseek(fp, 4L, 0);
+-    assert(mtime <= 0xFFFFFFFF);
+-    PyMarshal_WriteLongToFile((long)mtime, fp, Py_MARSHAL_VERSION);
+-    fflush(fp);
++    if (Py_GETENV("DETERMINISTIC_BUILD") == NULL) {
++        fseek(fp, 4L, 0);
++        assert(mtime <= 0xFFFFFFFF);
++        PyMarshal_WriteLongToFile((long)mtime, fp, Py_MARSHAL_VERSION);
++        fflush(fp);
++    }
+     fclose(fp);
+     if (Py_VerboseFlag)
+         PySys_WriteStderr("# wrote %s\n", cpathname);
+
diff --git a/pkgs/development/misc/resholve/cpython-2.7/find_library-gcc10.patch b/pkgs/development/misc/resholve/cpython-2.7/find_library-gcc10.patch
new file mode 100644
index 000000000000..4627baf119c1
--- /dev/null
+++ b/pkgs/development/misc/resholve/cpython-2.7/find_library-gcc10.patch
@@ -0,0 +1,79 @@
+Backport https://github.com/python/cpython/commit/82df3b3071bb003247c33eac4670775e9883c994
+and https://github.com/python/cpython/commit/27ac19cca2c639caaf6fedf3632fe6beb265f24f
+
+Fixes the check phase of python2Packages.cffi.
+
+--- a/Lib/ctypes/util.py
++++ b/Lib/ctypes/util.py
+@@ -87,6 +87,12 @@ elif os.name == "posix":
+     # Andreas Degert's find functions, using gcc, /sbin/ldconfig, objdump
+     import re, tempfile, errno
+ 
++    def _is_elf(filename):
++        "Return True if the given file is an ELF file"
++        elf_header = b'\x7fELF'
++        with open(filename, 'rb') as thefile:
++            return thefile.read(4) == elf_header
++
+     def _findLib_gcc(name):
+         # Run GCC's linker with the -t (aka --trace) option and examine the
+         # library name it prints out. The GCC command will fail because we
+@@ -110,10 +116,17 @@ elif os.name == "posix":
+                 # the normal behaviour of GCC if linking fails
+                 if e.errno != errno.ENOENT:
+                     raise
+-        res = re.search(expr, trace)
++        res = re.findall(expr, trace)
+         if not res:
+             return None
+-        return res.group(0)
++
++        for file in res:
++            # Check if the given file is an elf file: gcc can report
++            # some files that are linker scripts and not actual
++            # shared objects. See bpo-41976 for more details
++            if not _is_elf(file):
++                continue
++            return file
+ 
+ 
+     if sys.platform == "sunos5":
+@@ -237,8 +250,37 @@ elif os.name == "posix":
+         def _findSoname_ldconfig(name):
+             return None
+ 
++        def _findLib_ld(name):
++            # See issue #9998 for why this is needed
++            expr = r'[^\(\)\s]*lib%s\.[^\(\)\s]*' % re.escape(name)
++            cmd = ['ld', '-t']
++            libpath = os.environ.get('LD_LIBRARY_PATH')
++            if libpath:
++                for d in libpath.split(':'):
++                    cmd.extend(['-L', d])
++            cmd.extend(['-o', os.devnull, '-l%s' % name])
++            result = None
++            try:
++                p = subprocess.Popen(cmd, stdout=subprocess.PIPE,
++                                     stderr=subprocess.PIPE,
++                                     universal_newlines=True)
++                out, _ = p.communicate()
++                res = re.findall(expr, out)
++                for file in res:
++                    # Check if the given file is an elf file: gcc can report
++                    # some files that are linker scripts and not actual
++                    # shared objects. See bpo-41976 for more details
++                    if not _is_elf(file):
++                        continue
++                    return file
++            except Exception:
++                pass  # result will be None
++            return result
++
+         def find_library(name):
+-            return _findSoname_ldconfig(name) or _get_soname(_findLib_gcc(name))
++            # See issue #9998
++            return _findSoname_ldconfig(name) or \
++                   _get_soname(_findLib_gcc(name)) or _get_soname(_findLib_ld(name))
+ 
+ ################################################################
+ # test code
diff --git a/pkgs/development/misc/resholve/cpython-2.7/nix-store-mtime.patch b/pkgs/development/misc/resholve/cpython-2.7/nix-store-mtime.patch
new file mode 100644
index 000000000000..83f3fea1931b
--- /dev/null
+++ b/pkgs/development/misc/resholve/cpython-2.7/nix-store-mtime.patch
@@ -0,0 +1,12 @@
+diff -ru -x '*~' Python-2.7.1-orig/Python/import.c Python-2.7.1/Python/import.c
+--- Python-2.7.1-orig/Python/import.c	2010-05-20 20:37:55.000000000 +0200
++++ Python-2.7.1/Python/import.c	2011-01-04 15:55:11.000000000 +0100
+@@ -751,7 +751,7 @@
+         return NULL;
+     }
+     pyc_mtime = PyMarshal_ReadLongFromFile(fp);
+-    if (pyc_mtime != mtime) {
++    if (pyc_mtime != mtime && mtime != 1) {
+         if (Py_VerboseFlag)
+             PySys_WriteStderr("# %s has bad mtime\n", cpathname);
+         fclose(fp);
diff --git a/pkgs/development/misc/resholve/cpython-2.7/no-ldconfig.patch b/pkgs/development/misc/resholve/cpython-2.7/no-ldconfig.patch
new file mode 100644
index 000000000000..2a6b2a20dd19
--- /dev/null
+++ b/pkgs/development/misc/resholve/cpython-2.7/no-ldconfig.patch
@@ -0,0 +1,117 @@
+From 6b0f329a9f37110020ca02b35c8125391ef282b7 Mon Sep 17 00:00:00 2001
+From: Frederik Rietdijk <fridh@fridh.nl>
+Date: Sat, 24 Dec 2016 15:56:10 +0100
+Subject: [PATCH] no ldconfig
+
+---
+ Lib/ctypes/util.py | 35 +----------------------------------
+ Lib/uuid.py        | 47 -----------------------------------------------
+ 2 files changed, 1 insertion(+), 81 deletions(-)
+
+diff --git a/Lib/ctypes/util.py b/Lib/ctypes/util.py
+index ab10ec5..f253e34 100644
+--- a/Lib/ctypes/util.py
++++ b/Lib/ctypes/util.py
+@@ -235,40 +235,7 @@ elif os.name == "posix":
+     else:
+ 
+         def _findSoname_ldconfig(name):
+-            import struct
+-            if struct.calcsize('l') == 4:
+-                machine = os.uname()[4] + '-32'
+-            else:
+-                machine = os.uname()[4] + '-64'
+-            mach_map = {
+-                'x86_64-64': 'libc6,x86-64',
+-                'ppc64-64': 'libc6,64bit',
+-                'sparc64-64': 'libc6,64bit',
+-                's390x-64': 'libc6,64bit',
+-                'ia64-64': 'libc6,IA-64',
+-                }
+-            abi_type = mach_map.get(machine, 'libc6')
+-
+-            # XXX assuming GLIBC's ldconfig (with option -p)
+-            expr = r'\s+(lib%s\.[^\s]+)\s+\(%s' % (re.escape(name), abi_type)
+-
+-            env = dict(os.environ)
+-            env['LC_ALL'] = 'C'
+-            env['LANG'] = 'C'
+-            null = open(os.devnull, 'wb')
+-            try:
+-                with null:
+-                    p = subprocess.Popen(['/sbin/ldconfig', '-p'],
+-                                          stderr=null,
+-                                          stdout=subprocess.PIPE,
+-                                          env=env)
+-            except OSError:  # E.g. command not found
+-                return None
+-            [data, _] = p.communicate()
+-            res = re.search(expr, data)
+-            if not res:
+-                return None
+-            return res.group(1)
++            return None
+ 
+         def find_library(name):
+             return _findSoname_ldconfig(name) or _get_soname(_findLib_gcc(name))
+diff --git a/Lib/uuid.py b/Lib/uuid.py
+index 7432032..05eeee5 100644
+--- a/Lib/uuid.py
++++ b/Lib/uuid.py
+@@ -441,53 +441,6 @@ def _netbios_getnode():
+ 
+ # If ctypes is available, use it to find system routines for UUID generation.
+ _uuid_generate_time = _UuidCreate = None
+-try:
+-    import ctypes, ctypes.util
+-    import sys
+-
+-    # The uuid_generate_* routines are provided by libuuid on at least
+-    # Linux and FreeBSD, and provided by libc on Mac OS X.
+-    _libnames = ['uuid']
+-    if not sys.platform.startswith('win'):
+-        _libnames.append('c')
+-    for libname in _libnames:
+-        try:
+-            lib = ctypes.CDLL(ctypes.util.find_library(libname))
+-        except:
+-            continue
+-        if hasattr(lib, 'uuid_generate_time'):
+-            _uuid_generate_time = lib.uuid_generate_time
+-            break
+-    del _libnames
+-
+-    # The uuid_generate_* functions are broken on MacOS X 10.5, as noted
+-    # in issue #8621 the function generates the same sequence of values
+-    # in the parent process and all children created using fork (unless
+-    # those children use exec as well).
+-    #
+-    # Assume that the uuid_generate functions are broken from 10.5 onward,
+-    # the test can be adjusted when a later version is fixed.
+-    if sys.platform == 'darwin':
+-        import os
+-        if int(os.uname()[2].split('.')[0]) >= 9:
+-            _uuid_generate_time = None
+-
+-    # On Windows prior to 2000, UuidCreate gives a UUID containing the
+-    # hardware address.  On Windows 2000 and later, UuidCreate makes a
+-    # random UUID and UuidCreateSequential gives a UUID containing the
+-    # hardware address.  These routines are provided by the RPC runtime.
+-    # NOTE:  at least on Tim's WinXP Pro SP2 desktop box, while the last
+-    # 6 bytes returned by UuidCreateSequential are fixed, they don't appear
+-    # to bear any relationship to the MAC address of any network device
+-    # on the box.
+-    try:
+-        lib = ctypes.windll.rpcrt4
+-    except:
+-        lib = None
+-    _UuidCreate = getattr(lib, 'UuidCreateSequential',
+-                          getattr(lib, 'UuidCreate', None))
+-except:
+-    pass
+ 
+ def _unixdll_getnode():
+     """Get the hardware address on Unix using ctypes."""
+-- 
+2.11.0
+
diff --git a/pkgs/development/misc/resholve/cpython-2.7/no-win64-workaround.patch b/pkgs/development/misc/resholve/cpython-2.7/no-win64-workaround.patch
new file mode 100644
index 000000000000..685b1e83944e
--- /dev/null
+++ b/pkgs/development/misc/resholve/cpython-2.7/no-win64-workaround.patch
@@ -0,0 +1,37 @@
+From e6b247c8e524dbe5fc03b3492f628d0d5348bc49 Mon Sep 17 00:00:00 2001
+From: Victor Stinner <vstinner@redhat.com>
+Date: Tue, 18 Dec 2018 14:47:21 +0100
+Subject: [PATCH] bpo-35523: Remove ctypes callback workaround (GH-11211)
+
+Remove ctypes callback workaround: no longer create a callback at startup.
+Avoid SELinux alert on "import ctypes" and "import uuid".
+---
+ Lib/ctypes/__init__.py                                       | 5 -----
+ .../next/Library/2018-12-18-13-52-13.bpo-35523.SkoMno.rst    | 2 ++
+ 2 files changed, 2 insertions(+), 5 deletions(-)
+ create mode 100644 Misc/NEWS.d/next/Library/2018-12-18-13-52-13.bpo-35523.SkoMno.rst
+
+diff --git a/Lib/ctypes/__init__.py b/Lib/ctypes/__init__.py
+index 6146773988648..5f78beda5866e 100644
+--- a/Lib/ctypes/__init__.py
++++ b/Lib/ctypes/__init__.py
+@@ -266,11 +266,6 @@ def _reset_cache():
+     # _SimpleCData.c_char_p_from_param
+     POINTER(c_char).from_param = c_char_p.from_param
+     _pointer_type_cache[None] = c_void_p
+-    # XXX for whatever reasons, creating the first instance of a callback
+-    # function is needed for the unittests on Win64 to succeed.  This MAY
+-    # be a compiler bug, since the problem occurs only when _ctypes is
+-    # compiled with the MS SDK compiler.  Or an uninitialized variable?
+-    CFUNCTYPE(c_int)(lambda: None)
+ 
+ def create_unicode_buffer(init, size=None):
+     """create_unicode_buffer(aString) -> character array
+diff --git a/Misc/NEWS.d/next/Library/2018-12-18-13-52-13.bpo-35523.SkoMno.rst b/Misc/NEWS.d/next/Library/2018-12-18-13-52-13.bpo-35523.SkoMno.rst
+new file mode 100644
+index 0000000000000..94a9fd257383e
+--- /dev/null
++++ b/Misc/NEWS.d/next/Library/2018-12-18-13-52-13.bpo-35523.SkoMno.rst
+@@ -0,0 +1,2 @@
++Remove :mod:`ctypes` callback workaround: no longer create a callback at
++startup. Avoid SELinux alert on ``import ctypes`` and ``import uuid``.
diff --git a/pkgs/development/misc/resholve/cpython-2.7/profile-task.patch b/pkgs/development/misc/resholve/cpython-2.7/profile-task.patch
new file mode 100644
index 000000000000..9c085657ac9d
--- /dev/null
+++ b/pkgs/development/misc/resholve/cpython-2.7/profile-task.patch
@@ -0,0 +1,21 @@
+Backport from CPython 3.8 of a good list of tests to run for PGO.
+
+Upstream commit:
+  https://github.com/python/cpython/commit/4e16a4a31
+
+Upstream discussion:
+  https://bugs.python.org/issue36044
+
+diff --git a/Makefile.pre.in b/Makefile.pre.in
+index 00fdd21ce..713dc1e53 100644
+--- a/Makefile.pre.in
++++ b/Makefile.pre.in
+@@ -259,7 +259,7 @@ TCLTK_LIBS=
+ # The task to run while instrumented when building the profile-opt target.
+ # We exclude unittests with -x that take a rediculious amount of time to
+ # run in the instrumented training build or do not provide much value.
+-PROFILE_TASK=-m test.regrtest --pgo -x test_asyncore test_gdb test_multiprocessing test_subprocess
++PROFILE_TASK=-m test.regrtest --pgo test_array test_base64 test_binascii test_binop test_bisect test_bytes test_bz2 test_cmath test_codecs test_collections test_complex test_dataclasses test_datetime test_decimal test_difflib test_embed test_float test_fstring test_functools test_generators test_hashlib test_heapq test_int test_itertools test_json test_long test_lzma test_math test_memoryview test_operator test_ordered_dict test_pickle test_pprint test_re test_set test_sqlite test_statistics test_struct test_tabnanny test_time test_unicode test_xml_etree test_xml_etree_c
+ 
+ # report files for gcov / lcov coverage report
+ COVERAGE_INFO= $(abs_builddir)/coverage.info
diff --git a/pkgs/development/misc/resholve/cpython-2.7/python-2.7-distutils-C++.patch b/pkgs/development/misc/resholve/cpython-2.7/python-2.7-distutils-C++.patch
new file mode 100644
index 000000000000..78d9272d098a
--- /dev/null
+++ b/pkgs/development/misc/resholve/cpython-2.7/python-2.7-distutils-C++.patch
@@ -0,0 +1,259 @@
+--- a/Lib/distutils/cygwinccompiler.py
++++ b/Lib/distutils/cygwinccompiler.py
+@@ -117,8 +117,10 @@
+         # dllwrap 2.10.90 is buggy
+         if self.ld_version >= "2.10.90":
+             self.linker_dll = "gcc"
++            self.linker_dll_cxx = "g++"
+         else:
+             self.linker_dll = "dllwrap"
++            self.linker_dll_cxx = "dllwrap"
+ 
+         # ld_version >= "2.13" support -shared so use it instead of
+         # -mdll -static
+@@ -132,9 +134,13 @@
+         self.set_executables(compiler='gcc -mcygwin -O -Wall',
+                              compiler_so='gcc -mcygwin -mdll -O -Wall',
+                              compiler_cxx='g++ -mcygwin -O -Wall',
++                             compiler_so_cxx='g++ -mcygwin -mdll -O -Wall',
+                              linker_exe='gcc -mcygwin',
+                              linker_so=('%s -mcygwin %s' %
+-                                        (self.linker_dll, shared_option)))
++                                        (self.linker_dll, shared_option)),
++                             linker_exe_cxx='g++ -mcygwin',
++                             linker_so_cxx=('%s -mcygwin %s' %
++                                            (self.linker_dll_cxx, shared_option)))
+ 
+         # cygwin and mingw32 need different sets of libraries
+         if self.gcc_version == "2.91.57":
+@@ -160,8 +166,12 @@
+                 raise CompileError, msg
+         else: # for other files use the C-compiler
+             try:
+-                self.spawn(self.compiler_so + cc_args + [src, '-o', obj] +
+-                           extra_postargs)
++                if self.detect_language(src) == 'c++':
++                    self.spawn(self.compiler_so_cxx + cc_args + [src, '-o', obj] +
++                               extra_postargs)
++                else:
++                    self.spawn(self.compiler_so + cc_args + [src, '-o', obj] +
++                               extra_postargs)
+             except DistutilsExecError, msg:
+                 raise CompileError, msg
+ 
+@@ -327,9 +337,14 @@
+         self.set_executables(compiler='gcc%s -O -Wall' % no_cygwin,
+                              compiler_so='gcc%s -mdll -O -Wall' % no_cygwin,
+                              compiler_cxx='g++%s -O -Wall' % no_cygwin,
++                             compiler_so_cxx='g++%s -mdll -O -Wall' % no_cygwin,
+                              linker_exe='gcc%s' % no_cygwin,
+                              linker_so='%s%s %s %s'
+                                     % (self.linker_dll, no_cygwin,
++                                       shared_option, entry_point),
++                             linker_exe_cxx='g++%s' % no_cygwin,
++                             linker_so_cxx='%s%s %s %s'
++                                    % (self.linker_dll_cxx, no_cygwin,
+                                        shared_option, entry_point))
+         # Maybe we should also append -mthreads, but then the finished
+         # dlls need another dll (mingwm10.dll see Mingw32 docs)
+--- a/Lib/distutils/emxccompiler.py
++++ b/Lib/distutils/emxccompiler.py
+@@ -65,8 +65,12 @@
+         # XXX optimization, warnings etc. should be customizable.
+         self.set_executables(compiler='gcc -Zomf -Zmt -O3 -fomit-frame-pointer -mprobe -Wall',
+                              compiler_so='gcc -Zomf -Zmt -O3 -fomit-frame-pointer -mprobe -Wall',
++                             compiler_cxx='g++ -Zomf -Zmt -O3 -fomit-frame-pointer -mprobe -Wall',
++                             compiler_so_cxx='g++ -Zomf -Zmt -O3 -fomit-frame-pointer -mprobe -Wall',
+                              linker_exe='gcc -Zomf -Zmt -Zcrtdll',
+-                             linker_so='gcc -Zomf -Zmt -Zcrtdll -Zdll')
++                             linker_so='gcc -Zomf -Zmt -Zcrtdll -Zdll',
++                             linker_exe_cxx='g++ -Zomf -Zmt -Zcrtdll',
++                             linker_so_cxx='g++ -Zomf -Zmt -Zcrtdll -Zdll')
+ 
+         # want the gcc library statically linked (so that we don't have
+         # to distribute a version dependent on the compiler we have)
+@@ -83,8 +87,12 @@
+                 raise CompileError, msg
+         else: # for other files use the C-compiler
+             try:
+-                self.spawn(self.compiler_so + cc_args + [src, '-o', obj] +
+-                           extra_postargs)
++                if self.detect_language(src) == 'c++':
++                    self.spawn(self.compiler_so_cxx + cc_args + [src, '-o', obj] +
++                               extra_postargs)
++                else:
++                    self.spawn(self.compiler_so + cc_args + [src, '-o', obj] +
++                               extra_postargs)
+             except DistutilsExecError, msg:
+                 raise CompileError, msg
+ 
+--- a/Lib/distutils/sysconfig.py
++++ b/Lib/distutils/sysconfig.py
+@@ -170,10 +170,12 @@
+                 _osx_support.customize_compiler(_config_vars)
+                 _config_vars['CUSTOMIZED_OSX_COMPILER'] = 'True'
+ 
+-        (cc, cxx, cflags, ccshared, ldshared, so_ext, ar, ar_flags) = \
+-            get_config_vars('CC', 'CXX', 'CFLAGS',
+-                            'CCSHARED', 'LDSHARED', 'SO', 'AR',
+-                            'ARFLAGS')
++        (cc, cxx, ccshared, ldshared, ldcxxshared, so_ext, ar, ar_flags) = \
++            get_config_vars('CC', 'CXX', 'CCSHARED', 'LDSHARED', 'LDCXXSHARED',
++                            'SO', 'AR', 'ARFLAGS')
++
++        cflags = ''
++        cxxflags = ''
+ 
+         if 'CC' in os.environ:
+             newcc = os.environ['CC']
+@@ -188,19 +190,27 @@
+             cxx = os.environ['CXX']
+         if 'LDSHARED' in os.environ:
+             ldshared = os.environ['LDSHARED']
++        if 'LDCXXSHARED' in os.environ:
++            ldcxxshared = os.environ['LDCXXSHARED']
+         if 'CPP' in os.environ:
+             cpp = os.environ['CPP']
+         else:
+             cpp = cc + " -E"           # not always
+         if 'LDFLAGS' in os.environ:
+             ldshared = ldshared + ' ' + os.environ['LDFLAGS']
++            ldcxxshared = ldcxxshared + ' ' + os.environ['LDFLAGS']
+         if 'CFLAGS' in os.environ:
+             cflags = cflags + ' ' + os.environ['CFLAGS']
+             ldshared = ldshared + ' ' + os.environ['CFLAGS']
++        if 'CXXFLAGS' in os.environ:
++            cxxflags = os.environ['CXXFLAGS']
++            ldcxxshared = ldcxxshared + ' ' + os.environ['CXXFLAGS']
+         if 'CPPFLAGS' in os.environ:
+             cpp = cpp + ' ' + os.environ['CPPFLAGS']
+             cflags = cflags + ' ' + os.environ['CPPFLAGS']
++            cxxflags = cxxflags + ' ' + os.environ['CPPFLAGS']
+             ldshared = ldshared + ' ' + os.environ['CPPFLAGS']
++            ldcxxshared = ldcxxshared + ' ' + os.environ['CPPFLAGS']
+         if 'AR' in os.environ:
+             ar = os.environ['AR']
+         if 'ARFLAGS' in os.environ:
+@@ -209,13 +219,17 @@
+             archiver = ar + ' ' + ar_flags
+ 
+         cc_cmd = cc + ' ' + cflags
++        cxx_cmd = cxx + ' ' + cxxflags
+         compiler.set_executables(
+             preprocessor=cpp,
+             compiler=cc_cmd,
+             compiler_so=cc_cmd + ' ' + ccshared,
+-            compiler_cxx=cxx,
++            compiler_cxx=cxx_cmd,
++            compiler_so_cxx=cxx_cmd + ' ' + ccshared,
+             linker_so=ldshared,
+             linker_exe=cc,
++            linker_so_cxx=ldcxxshared,
++            linker_exe_cxx=cxx,
+             archiver=archiver)
+ 
+         compiler.shared_lib_extension = so_ext
+--- a/Lib/distutils/unixccompiler.py
++++ b/Lib/distutils/unixccompiler.py
+@@ -55,14 +55,17 @@
+     # are pretty generic; they will probably have to be set by an outsider
+     # (eg. using information discovered by the sysconfig about building
+     # Python extensions).
+-    executables = {'preprocessor' : None,
+-                   'compiler'     : ["cc"],
+-                   'compiler_so'  : ["cc"],
+-                   'compiler_cxx' : ["cc"],
+-                   'linker_so'    : ["cc", "-shared"],
+-                   'linker_exe'   : ["cc"],
+-                   'archiver'     : ["ar", "-cr"],
+-                   'ranlib'       : None,
++    executables = {'preprocessor'    : None,
++                   'compiler'        : ["cc"],
++                   'compiler_so'     : ["cc"],
++                   'compiler_cxx'    : ["c++"],
++                   'compiler_so_cxx' : ["c++"],
++                   'linker_so'       : ["cc", "-shared"],
++                   'linker_exe'      : ["cc"],
++                   'linker_so_cxx'   : ["c++", "-shared"],
++                   'linker_exe_cxx'  : ["c++"],
++                   'archiver'        : ["ar", "-cr"],
++                   'ranlib'          : None,
+                   }
+ 
+     if sys.platform[:6] == "darwin":
+@@ -112,12 +115,19 @@
+ 
+     def _compile(self, obj, src, ext, cc_args, extra_postargs, pp_opts):
+         compiler_so = self.compiler_so
++        compiler_so_cxx = self.compiler_so_cxx
+         if sys.platform == 'darwin':
+             compiler_so = _osx_support.compiler_fixup(compiler_so,
+                                                     cc_args + extra_postargs)
++            compiler_so_cxx = _osx_support.compiler_fixup(compiler_so_cxx,
++                                                    cc_args + extra_postargs)
+         try:
+-            self.spawn(compiler_so + cc_args + [src, '-o', obj] +
+-                       extra_postargs)
++            if self.detect_language(src) == 'c++':
++                self.spawn(compiler_so_cxx + cc_args + [src, '-o', obj] +
++                           extra_postargs)
++            else:
++                self.spawn(compiler_so + cc_args + [src, '-o', obj] +
++                           extra_postargs)
+         except DistutilsExecError, msg:
+             raise CompileError, msg
+ 
+@@ -174,23 +184,16 @@
+                 ld_args.extend(extra_postargs)
+             self.mkpath(os.path.dirname(output_filename))
+             try:
+-                if target_desc == CCompiler.EXECUTABLE:
+-                    linker = self.linker_exe[:]
++                if target_lang == "c++":
++                    if target_desc == CCompiler.EXECUTABLE:
++                        linker = self.linker_exe_cxx[:]
++                    else:
++                        linker = self.linker_so_cxx[:]
+                 else:
+-                    linker = self.linker_so[:]
+-                if target_lang == "c++" and self.compiler_cxx:
+-                    # skip over environment variable settings if /usr/bin/env
+-                    # is used to set up the linker's environment.
+-                    # This is needed on OSX. Note: this assumes that the
+-                    # normal and C++ compiler have the same environment
+-                    # settings.
+-                    i = 0
+-                    if os.path.basename(linker[0]) == "env":
+-                        i = 1
+-                        while '=' in linker[i]:
+-                            i = i + 1
+-
+-                    linker[i] = self.compiler_cxx[i]
++                    if target_desc == CCompiler.EXECUTABLE:
++                        linker = self.linker_exe[:]
++                    else:
++                        linker = self.linker_so[:]
+ 
+                 if sys.platform == 'darwin':
+                     linker = _osx_support.compiler_fixup(linker, ld_args)
+--- a/Lib/_osx_support.py
++++ b/Lib/_osx_support.py
+@@ -14,13 +14,13 @@
+ # configuration variables that may contain universal build flags,
+ # like "-arch" or "-isdkroot", that may need customization for
+ # the user environment
+-_UNIVERSAL_CONFIG_VARS = ('CFLAGS', 'LDFLAGS', 'CPPFLAGS', 'BASECFLAGS',
+-                            'BLDSHARED', 'LDSHARED', 'CC', 'CXX',
+-                            'PY_CFLAGS', 'PY_LDFLAGS', 'PY_CPPFLAGS',
+-                            'PY_CORE_CFLAGS')
++_UNIVERSAL_CONFIG_VARS = ('CFLAGS', 'CXXFLAGS', 'LDFLAGS', 'CPPFLAGS',
++                          'BASECFLAGS', 'BLDSHARED', 'LDSHARED', 'LDCXXSHARED',
++                          'CC', 'CXX', 'PY_CFLAGS', 'PY_LDFLAGS',
++                          'PY_CPPFLAGS', 'PY_CORE_CFLAGS')
+ 
+ # configuration variables that may contain compiler calls
+-_COMPILER_CONFIG_VARS = ('BLDSHARED', 'LDSHARED', 'CC', 'CXX')
++_COMPILER_CONFIG_VARS = ('BLDSHARED', 'LDSHARED', 'LDCXXSHARED', 'CC', 'CXX')
+ 
+ # prefix added to original configuration variable names
+ _INITPRE = '_OSX_SUPPORT_INITIAL_'
\ No newline at end of file
diff --git a/pkgs/development/misc/resholve/cpython-2.7/search-path.patch b/pkgs/development/misc/resholve/cpython-2.7/search-path.patch
new file mode 100644
index 000000000000..2e7b7526c0ce
--- /dev/null
+++ b/pkgs/development/misc/resholve/cpython-2.7/search-path.patch
@@ -0,0 +1,27 @@
+diff -rc Python-2.4.4-orig/setup.py Python-2.4.4/setup.py
+*** Python-2.4.4-orig/setup.py	2006-10-08 19:41:25.000000000 +0200
+--- Python-2.4.4/setup.py	2007-05-27 16:04:54.000000000 +0200
+***************
+*** 279,288 ****
+          # Check for AtheOS which has libraries in non-standard locations
+          if platform == 'atheos':
+              lib_dirs += ['/system/libs', '/atheos/autolnk/lib']
+-             lib_dirs += os.getenv('LIBRARY_PATH', '').split(os.pathsep)
+              inc_dirs += ['/system/include', '/atheos/autolnk/include']
+-             inc_dirs += os.getenv('C_INCLUDE_PATH', '').split(os.pathsep)
+  
+          # OSF/1 and Unixware have some stuff in /usr/ccs/lib (like -ldb)
+          if platform in ['osf1', 'unixware7', 'openunix8']:
+              lib_dirs += ['/usr/ccs/lib']
+--- 279,289 ----
+          # Check for AtheOS which has libraries in non-standard locations
+          if platform == 'atheos':
+              lib_dirs += ['/system/libs', '/atheos/autolnk/lib']
+              inc_dirs += ['/system/include', '/atheos/autolnk/include']
+  
++         lib_dirs += os.getenv('LIBRARY_PATH', '').split(os.pathsep)
++         inc_dirs += os.getenv('C_INCLUDE_PATH', '').split(os.pathsep)
++         
+          # OSF/1 and Unixware have some stuff in /usr/ccs/lib (like -ldb)
+          if platform in ['osf1', 'unixware7', 'openunix8']:
+              lib_dirs += ['/usr/ccs/lib']
diff --git a/pkgs/development/misc/resholve/cpython-2.7/use-correct-tcl-tk-on-darwin.patch b/pkgs/development/misc/resholve/cpython-2.7/use-correct-tcl-tk-on-darwin.patch
new file mode 100644
index 000000000000..b73f62b97ec5
--- /dev/null
+++ b/pkgs/development/misc/resholve/cpython-2.7/use-correct-tcl-tk-on-darwin.patch
@@ -0,0 +1,48 @@
+diff --git a/setup.py b/setup.py
+index 2779658..902d0eb 100644
+--- a/setup.py
++++ b/setup.py
+@@ -1699,9 +1699,6 @@ class PyBuildExt(build_ext):
+         # Rather than complicate the code below, detecting and building
+         # AquaTk is a separate method. Only one Tkinter will be built on
+         # Darwin - either AquaTk, if it is found, or X11 based Tk.
+-        if (host_platform == 'darwin' and
+-            self.detect_tkinter_darwin(inc_dirs, lib_dirs)):
+-            return
+
+         # Assume we haven't found any of the libraries or include files
+         # The versions with dots are used on Unix, and the versions without
+@@ -1747,22 +1744,6 @@ class PyBuildExt(build_ext):
+             if dir not in include_dirs:
+                 include_dirs.append(dir)
+
+-        # Check for various platform-specific directories
+-        if host_platform == 'sunos5':
+-            include_dirs.append('/usr/openwin/include')
+-            added_lib_dirs.append('/usr/openwin/lib')
+-        elif os.path.exists('/usr/X11R6/include'):
+-            include_dirs.append('/usr/X11R6/include')
+-            added_lib_dirs.append('/usr/X11R6/lib64')
+-            added_lib_dirs.append('/usr/X11R6/lib')
+-        elif os.path.exists('/usr/X11R5/include'):
+-            include_dirs.append('/usr/X11R5/include')
+-            added_lib_dirs.append('/usr/X11R5/lib')
+-        else:
+-            # Assume default location for X11
+-            include_dirs.append('/usr/X11/include')
+-            added_lib_dirs.append('/usr/X11/lib')
+-
+         # If Cygwin, then verify that X is installed before proceeding
+         if host_platform == 'cygwin':
+             x11_inc = find_file('X11/Xlib.h', [], include_dirs)
+@@ -1786,10 +1767,6 @@ class PyBuildExt(build_ext):
+         if host_platform in ['aix3', 'aix4']:
+             libs.append('ld')
+
+-        # Finally, link with the X11 libraries (not appropriate on cygwin)
+-        if host_platform != "cygwin":
+-            libs.append('X11')
+-
+         ext = Extension('_tkinter', ['_tkinter.c', 'tkappinit.c'],
+                         define_macros=[('WITH_APPINIT', 1)] + defs,
+                         include_dirs = include_dirs,
diff --git a/pkgs/development/misc/resholve/python2/mk-python-derivation.nix b/pkgs/development/misc/resholve/python2/mk-python-derivation.nix
new file mode 100644
index 000000000000..e6e660d704e5
--- /dev/null
+++ b/pkgs/development/misc/resholve/python2/mk-python-derivation.nix
@@ -0,0 +1,324 @@
+# Generic builder only used for EOL and deprecated Python 2.
+
+{
+  lib,
+  config,
+  python,
+  # Allow passing in a custom stdenv to buildPython*.override
+  stdenv,
+  wrapPython,
+  unzip,
+  ensureNewerSourcesForZipFilesHook,
+  # Whether the derivation provides a Python module or not.
+  toPythonModule,
+  namePrefix,
+  update-python-libraries,
+  setuptools,
+  pipBuildHook,
+  pipInstallHook,
+  pythonCatchConflictsHook,
+  pythonImportsCheckHook,
+  pythonOutputDistHook,
+  pythonRemoveBinBytecodeHook,
+  pythonRemoveTestsDirHook,
+  setuptoolsBuildHook,
+  wheelUnpackHook,
+  eggUnpackHook,
+  eggBuildHook,
+  eggInstallHook,
+}:
+lib.extendMkDerivation {
+  constructDrv = stdenv.mkDerivation;
+
+  excludeDrvArgNames = [
+    "disabled"
+    "checkPhase"
+    "checkInputs"
+    "nativeCheckInputs"
+    "doCheck"
+    "doInstallCheck"
+    "dontWrapPythonPrograms"
+    "catchConflicts"
+    "format"
+    "disabledTestPaths"
+  ];
+
+  extendDrvArgs =
+    finalAttrs:
+    {
+      name ? "${attrs.pname}-${attrs.version}",
+
+      # Build-time dependencies for the package
+      nativeBuildInputs ? [ ],
+
+      # Run-time dependencies for the package
+      buildInputs ? [ ],
+
+      # Dependencies needed for running the checkPhase.
+      # These are added to buildInputs when doCheck = true.
+      checkInputs ? [ ],
+      nativeCheckInputs ? [ ],
+
+      # propagate build dependencies so in case we have A -> B -> C,
+      # C can import package A propagated by B
+      propagatedBuildInputs ? [ ],
+
+      # DEPRECATED: use propagatedBuildInputs
+      pythonPath ? [ ],
+
+      # Enabled to detect some (native)BuildInputs mistakes
+      strictDeps ? true,
+
+      outputs ? [ "out" ],
+
+      # used to disable derivation, useful for specific python versions
+      disabled ? false,
+
+      # Raise an error if two packages are installed with the same name
+      # TODO: For cross we probably need a different PYTHONPATH, or not
+      # add the runtime deps until after buildPhase.
+      catchConflicts ? (python.stdenv.hostPlatform == python.stdenv.buildPlatform),
+
+      # Additional arguments to pass to the makeWrapper function, which wraps
+      # generated binaries.
+      makeWrapperArgs ? [ ],
+
+      # Skip wrapping of python programs altogether
+      dontWrapPythonPrograms ? false,
+
+      # Don't use Pip to install a wheel
+      # Note this is actually a variable for the pipInstallPhase in pip's setupHook.
+      # It's included here to prevent an infinite recursion.
+      dontUsePipInstall ? false,
+
+      # Skip setting the PYTHONNOUSERSITE environment variable in wrapped programs
+      permitUserSite ? false,
+
+      # Remove bytecode from bin folder.
+      # When a Python script has the extension `.py`, bytecode is generated
+      # Typically, executables in bin have no extension, so no bytecode is generated.
+      # However, some packages do provide executables with extensions, and thus bytecode is generated.
+      removeBinBytecode ? true,
+
+      # Several package formats are supported.
+      # "setuptools" : Install a common setuptools/distutils based package. This builds a wheel.
+      # "wheel" : Install from a pre-compiled wheel.
+      # "pyproject": Install a package using a ``pyproject.toml`` file (PEP517). This builds a wheel.
+      # "egg": Install a package from an egg.
+      # "other" : Provide your own buildPhase and installPhase.
+      format ? "setuptools",
+
+      meta ? { },
+
+      passthru ? { },
+
+      doCheck ? true,
+
+      disabledTestPaths ? [ ],
+
+      ...
+    }@attrs:
+
+    let
+      withDistOutput = lib.elem format [
+        "pyproject"
+        "setuptools"
+        "wheel"
+      ];
+
+      name_ = name;
+
+      validatePythonMatches =
+        attrName:
+        let
+          isPythonModule =
+            drv:
+            # all pythonModules have the pythonModule attribute
+            (drv ? "pythonModule")
+            # Some pythonModules are turned in to a pythonApplication by setting the field to false
+            && (!builtins.isBool drv.pythonModule);
+          isMismatchedPython = drv: drv.pythonModule != python;
+
+          optionalLocation =
+            let
+              pos = builtins.unsafeGetAttrPos (if attrs ? "pname" then "pname" else "name") attrs;
+            in
+            lib.optionalString (pos != null) " at ${pos.file}:${toString pos.line}:${toString pos.column}";
+
+          leftPadName =
+            name: against:
+            let
+              len = lib.max (lib.stringLength name) (lib.stringLength against);
+            in
+            lib.strings.fixedWidthString len " " name;
+
+          throwMismatch =
+            drv:
+            let
+              myName = "'${namePrefix}${name}'";
+              theirName = "'${drv.name}'";
+            in
+            throw ''
+              Python version mismatch in ${myName}:
+
+              The Python derivation ${myName} depends on a Python derivation
+              named ${theirName}, but the two derivations use different versions
+              of Python:
+
+                  ${leftPadName myName theirName} uses ${python}
+                  ${leftPadName theirName myName} uses ${toString drv.pythonModule}
+
+              Possible solutions:
+
+                * If ${theirName} is a Python library, change the reference to ${theirName}
+                  in the ${attrName} of ${myName} to use a ${theirName} built from the same
+                  version of Python
+
+                * If ${theirName} is used as a tool during the build, move the reference to
+                  ${theirName} in ${myName} from ${attrName} to nativeBuildInputs
+
+                * If ${theirName} provides executables that are called at run time, pass its
+                  bin path to makeWrapperArgs:
+
+                      makeWrapperArgs = [ "--prefix PATH : ''${lib.makeBinPath [ ${lib.getName drv} ] }" ];
+
+              ${optionalLocation}
+            '';
+
+          checkDrv = drv: if (isPythonModule drv) && (isMismatchedPython drv) then throwMismatch drv else drv;
+
+        in
+        inputs: map checkDrv inputs;
+
+    in
+    {
+
+      name = namePrefix + name_;
+
+      nativeBuildInputs = [
+        python
+        wrapPython
+        ensureNewerSourcesForZipFilesHook # move to wheel installer (pip) or builder (setuptools, ...)?
+        pythonRemoveTestsDirHook
+      ]
+      ++ lib.optionals catchConflicts [
+        pythonCatchConflictsHook
+      ]
+      ++ lib.optionals removeBinBytecode [
+        pythonRemoveBinBytecodeHook
+      ]
+      ++ lib.optionals (lib.hasSuffix "zip" (attrs.src.name or "")) [
+        unzip
+      ]
+      ++ lib.optionals (format == "setuptools") [
+        setuptoolsBuildHook
+      ]
+      ++ lib.optionals (format == "pyproject") [
+        pipBuildHook
+      ]
+      ++ lib.optionals (format == "wheel") [
+        wheelUnpackHook
+      ]
+      ++ lib.optionals (format == "egg") [
+        eggUnpackHook
+        eggBuildHook
+        eggInstallHook
+      ]
+      ++ lib.optionals (format != "other") [
+        pipInstallHook
+      ]
+      ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [
+        # This is a test, however, it should be ran independent of the checkPhase and checkInputs
+        pythonImportsCheckHook
+      ]
+      ++ lib.optionals withDistOutput [
+        pythonOutputDistHook
+      ]
+      ++ nativeBuildInputs;
+
+      buildInputs = validatePythonMatches "buildInputs" (buildInputs ++ pythonPath);
+
+      propagatedBuildInputs = validatePythonMatches "propagatedBuildInputs" (
+        propagatedBuildInputs
+        ++ [
+          # we propagate python even for packages transformed with 'toPythonApplication'
+          # this pollutes the PATH but avoids rebuilds
+          # see https://github.com/NixOS/nixpkgs/issues/170887 for more context
+          python
+        ]
+      );
+
+      inherit strictDeps;
+
+      env = {
+        LANG = "${if python.stdenv.hostPlatform.isDarwin then "en_US" else "C"}.UTF-8";
+      }
+      // (attrs.env or { });
+
+      # Python packages don't have a checkPhase, only an installCheckPhase
+      doCheck = false;
+      doInstallCheck = attrs.doCheck or true;
+      nativeInstallCheckInputs = nativeCheckInputs;
+      installCheckInputs = checkInputs;
+
+      postFixup =
+        lib.optionalString (!dontWrapPythonPrograms) ''
+          wrapPythonPrograms
+        ''
+        + attrs.postFixup or "";
+
+      # Python packages built through cross-compilation are always for the host platform.
+      disallowedReferences = lib.optionals (python.stdenv.hostPlatform != python.stdenv.buildPlatform) [
+        python.pythonOnBuildForHost
+      ];
+
+      outputs = outputs ++ lib.optional withDistOutput "dist";
+
+      passthru = {
+        inherit
+          disabled
+          ;
+        updateScript =
+          let
+            filename = builtins.head (lib.splitString ":" finalAttrs.finalPackage.meta.position);
+          in
+          [
+            update-python-libraries
+            filename
+          ];
+      }
+      // passthru;
+
+      meta = {
+        # default to python's platforms
+        platforms = python.meta.platforms;
+        isBuildPythonPackage = python.meta.platforms;
+      }
+      // meta;
+    }
+    // lib.optionalAttrs (attrs ? checkPhase) {
+      # If given use the specified checkPhase, otherwise use the setup hook.
+      # Longer-term we should get rid of `checkPhase` and use `installCheckPhase`.
+      installCheckPhase = attrs.checkPhase;
+    }
+    // lib.optionalAttrs (disabledTestPaths != [ ]) {
+      disabledTestPaths = lib.escapeShellArgs disabledTestPaths;
+    };
+
+  transformDrv =
+    let
+      # Workaround to make the `lib.extendDerivation`-based disabled functionality
+      # respect `<pkg>.overrideAttrs`
+      # It doesn't cover `<pkg>.<output>.overrideAttrs`.
+      disablePythonPackage =
+        drv:
+        lib.extendDerivation (
+          drv.disabled
+          -> throw "${lib.removePrefix namePrefix drv.name} not supported for interpreter ${python.executable}"
+        ) { } drv
+        // {
+          overrideAttrs = fdrv: disablePythonPackage (drv.overrideAttrs fdrv);
+        };
+    in
+    drv: disablePythonPackage (toPythonModule drv);
+}
diff --git a/pkgs/development/misc/resholve/python27-docs/2.7-html.nix b/pkgs/development/misc/resholve/python27-docs/2.7-html.nix
new file mode 100644
index 000000000000..e706fc0b9125
--- /dev/null
+++ b/pkgs/development/misc/resholve/python27-docs/2.7-html.nix
@@ -0,0 +1,24 @@
+# This file was generated and will be overwritten by ./generate.sh
+
+{
+  stdenv,
+  lib,
+  fetchurl,
+}:
+
+stdenv.mkDerivation {
+  pname = "python27-docs-html";
+  version = "2.7.18";
+
+  src = fetchurl {
+    url = "https://www.python.org/ftp/python/doc/2.7.18/python-2.7.18-docs-html.tar.bz2";
+    sha256 = "03igxwpqc2lvzspnj78zz1prnmfwwj00jbvh1wsxvb0wayd5wi10";
+  };
+  installPhase = ''
+    mkdir -p $out/share/doc/python27
+    cp -R ./ $out/share/doc/python27/html
+  '';
+  meta = {
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/misc/resholve/python27-docs/2.7-pdf-a4.nix b/pkgs/development/misc/resholve/python27-docs/2.7-pdf-a4.nix
new file mode 100644
index 000000000000..31d8a2fe337f
--- /dev/null
+++ b/pkgs/development/misc/resholve/python27-docs/2.7-pdf-a4.nix
@@ -0,0 +1,24 @@
+# This file was generated and will be overwritten by ./generate.sh
+
+{
+  stdenv,
+  lib,
+  fetchurl,
+}:
+
+stdenv.mkDerivation {
+  pname = "python27-docs-pdf-a4";
+  version = "2.7.18";
+
+  src = fetchurl {
+    url = "https://www.python.org/ftp/python/doc/2.7.18/python-2.7.18-docs-pdf-a4.tar.bz2";
+    sha256 = "0rxb2fpxwivjpk5wi2pl1fqibr4khf9s0yq6a49k9b4awi9nkb6v";
+  };
+  installPhase = ''
+    mkdir -p $out/share/doc/python27
+    cp -R ./ $out/share/doc/python27/pdf-a4
+  '';
+  meta = {
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/misc/resholve/python27-docs/2.7-pdf-letter.nix b/pkgs/development/misc/resholve/python27-docs/2.7-pdf-letter.nix
new file mode 100644
index 000000000000..7ee205efc947
--- /dev/null
+++ b/pkgs/development/misc/resholve/python27-docs/2.7-pdf-letter.nix
@@ -0,0 +1,24 @@
+# This file was generated and will be overwritten by ./generate.sh
+
+{
+  stdenv,
+  lib,
+  fetchurl,
+}:
+
+stdenv.mkDerivation {
+  pname = "python27-docs-pdf-letter";
+  version = "2.7.18";
+
+  src = fetchurl {
+    url = "https://www.python.org/ftp/python/doc/2.7.18/python-2.7.18-docs-pdf-letter.tar.bz2";
+    sha256 = "07hbqvrdlq01cb95r1574bxqqhiqbkj4f92wzlq4d6dq1l272nan";
+  };
+  installPhase = ''
+    mkdir -p $out/share/doc/python27
+    cp -R ./ $out/share/doc/python27/pdf-letter
+  '';
+  meta = {
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/misc/resholve/python27-docs/2.7-text.nix b/pkgs/development/misc/resholve/python27-docs/2.7-text.nix
new file mode 100644
index 000000000000..8caea548ffa0
--- /dev/null
+++ b/pkgs/development/misc/resholve/python27-docs/2.7-text.nix
@@ -0,0 +1,24 @@
+# This file was generated and will be overwritten by ./generate.sh
+
+{
+  stdenv,
+  lib,
+  fetchurl,
+}:
+
+stdenv.mkDerivation {
+  pname = "python27-docs-text";
+  version = "2.7.18";
+
+  src = fetchurl {
+    url = "https://www.python.org/ftp/python/doc/2.7.18/python-2.7.18-docs-text.tar.bz2";
+    sha256 = "1wj7mxs52kp5lmn5mvv574sygkfnk00kbz9ya9c03yfq5dd5nvy8";
+  };
+  installPhase = ''
+    mkdir -p $out/share/doc/python27
+    cp -R ./ $out/share/doc/python27/text
+  '';
+  meta = {
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/misc/resholve/python27.nix b/pkgs/development/misc/resholve/python27.nix
index 06b138655b4c..677cf13dc0d8 100644
--- a/pkgs/development/misc/resholve/python27.nix
+++ b/pkgs/development/misc/resholve/python27.nix
@@ -11,9 +11,33 @@ let
         knownVulnerabilities = [ ];
       };
     });
+
+  passthruFun = import ../../interpreters/python/passthrufun.nix {
+    inherit lib;
+    inherit (pkgsBuildHost)
+      stdenv
+      callPackage
+      pythonPackagesExtensions
+      config
+      makeScopeWithSplicing'
+      ;
+  };
+
+  python27Base = pkgsBuildHost.callPackage ./cpython-2.7 {
+    self = python27;
+    sourceVersion = {
+      major = "2";
+      minor = "7";
+      patch = "18";
+      suffix = ".12"; # ActiveState's Python 2 extended support
+    };
+    hash = "sha256-RuEgfpags9wJm9Xe0daotqUx4knABEUc7DvtgnQXEfE=";
+    inherit passthruFun;
+  };
+
   # We are removing `meta.knownVulnerabilities` from `python27`,
   # and setting it in `resholve` itself.
-  python27 = (removeKnownVulnerabilities pkgsBuildHost.pythonInterpreters.python27).override {
+  python27 = (removeKnownVulnerabilities python27Base).override {
     self = python27;
     pkgsBuildHost = pkgsBuildHost // {
       inherit python27;
