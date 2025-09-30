From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] cpython: fix cygwin build
Date: Tue, 30 Sep 2025 16:23:57 +0000
Message-ID: <447520.patch.8f1ab5f74a0c@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/8f1ab5f74a0c605893f49dcd9e6101d4dcc8e6e1
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/cpython/default.nix   |  77 ++++++----
 .../python/cpython/fix-cygwin-build.patch     | 145 ++++++++++++++++++
 2 files changed, 191 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/development/interpreters/python/cpython/fix-cygwin-build.patch

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 13ede05bf2b7..85a7b65898ca 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -211,7 +211,8 @@ let
   ++
     optionals
       (
-        (!stdenv.hostPlatform.isDarwin && !withMinimalDeps)
+        # on cygwin this is needed for fix-cygwin-build.patch
+        (!stdenv.hostPlatform.isDarwin && !withMinimalDeps || stdenv.hostPlatform.isCygwin)
         || (stdenv.hostPlatform != stdenv.buildPlatform && stdenv.hostPlatform.isFreeBSD)
       )
       [
@@ -435,7 +436,8 @@ stdenv.mkDerivation (finalAttrs: {
       "mingw-python3_setenv.patch"
       "mingw-python3_win-modules.patch"
     ])
-  );
+  )
+  ++ optionals stdenv.hostPlatform.isCygwin [ ./fix-cygwin-build.patch ];
 
   postPatch =
     optionalString (!stdenv.hostPlatform.isWindows) ''
@@ -728,6 +730,9 @@ stdenv.mkDerivation (finalAttrs: {
 
       echo linking DLLs for python’s compiled librairies
       linkDLLsInfolder $out/lib/python*/lib-dynload/
+    ''
+    + optionalString stdenv.hostPlatform.isCygwin ''
+      linkDLLsDir="$out"/bin linkDLLs "$out"/lib/python*/lib-dynload/*.cpython-*.dll
     '';
 
   preFixup = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
@@ -737,34 +742,40 @@ stdenv.mkDerivation (finalAttrs: {
 
   # Add CPython specific setup-hook that configures distutils.sysconfig to
   # always load sysconfigdata from host Python.
-  postFixup = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-    # https://github.com/python/cpython/blob/e488e300f5c01289c10906c2e53a8e43d6de32d8/configure.ac#L78
-    sysconfigdataName="$(make --eval $'print-sysconfigdata-name:
-    \t@echo _sysconfigdata_$(ABIFLAGS)_$(MACHDEP)_$(MULTIARCH) ' print-sysconfigdata-name)"
-
-    # The CPython interpreter contains a _sysconfigdata_<platform specific suffix>
-    # module that is imported by the sysconfig and distutils.sysconfig modules.
-    # The sysconfigdata module is generated at build time and contains settings
-    # required for building Python extension modules, such as include paths and
-    # other compiler flags. By default, the sysconfigdata module is loaded from
-    # the currently running interpreter (ie. the build platform interpreter), but
-    # when cross-compiling we want to load it from the host platform interpreter.
-    # This can be done using the _PYTHON_SYSCONFIGDATA_NAME environment variable.
-    # The _PYTHON_HOST_PLATFORM variable also needs to be set to get the correct
-    # platform suffix on extension modules. The correct values for these variables
-    # are not documented, and must be derived from the configure script (see links
-    # below).
-    cat <<EOF >> "$out/nix-support/setup-hook"
-    sysconfigdataHook() {
-      if [ "\$1" = '$out' ]; then
-        export _PYTHON_HOST_PLATFORM='${pythonHostPlatform}'
-        export _PYTHON_SYSCONFIGDATA_NAME='$sysconfigdataName'
-      fi
-    }
-
-    addEnvHooks "\$hostOffset" sysconfigdataHook
-    EOF
-  '';
+  postFixup =
+    lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+      # https://github.com/python/cpython/blob/e488e300f5c01289c10906c2e53a8e43d6de32d8/configure.ac#L78
+      sysconfigdataName="$(make --eval $'print-sysconfigdata-name:
+      \t@echo _sysconfigdata_$(ABIFLAGS)_$(MACHDEP)_$(MULTIARCH) ' print-sysconfigdata-name)"
+
+      # The CPython interpreter contains a _sysconfigdata_<platform specific suffix>
+      # module that is imported by the sysconfig and distutils.sysconfig modules.
+      # The sysconfigdata module is generated at build time and contains settings
+      # required for building Python extension modules, such as include paths and
+      # other compiler flags. By default, the sysconfigdata module is loaded from
+      # the currently running interpreter (ie. the build platform interpreter), but
+      # when cross-compiling we want to load it from the host platform interpreter.
+      # This can be done using the _PYTHON_SYSCONFIGDATA_NAME environment variable.
+      # The _PYTHON_HOST_PLATFORM variable also needs to be set to get the correct
+      # platform suffix on extension modules. The correct values for these variables
+      # are not documented, and must be derived from the configure script (see links
+      # below).
+      cat <<EOF >> "$out/nix-support/setup-hook"
+      sysconfigdataHook() {
+        if [ "\$1" = '$out' ]; then
+          export _PYTHON_HOST_PLATFORM='${pythonHostPlatform}'
+          export _PYTHON_SYSCONFIGDATA_NAME='$sysconfigdataName'
+        fi
+      }
+
+      addEnvHooks "\$hostOffset" sysconfigdataHook
+      EOF
+    ''
+    # borrowed from cygwin python39.cygport
+    # this is needed for the flags in python3.pc to work
+    + optionalString stdenv.hostPlatform.isCygwin ''
+      cp libpython*.dll.a "$out"/lib
+    '';
 
   # Enforce that we don't have references to the OpenSSL -dev package, which we
   # explicitly specify in our configure flags above.
@@ -852,7 +863,11 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.psfl;
     pkgConfigModules = [ "python3" ];
     platforms =
-      lib.platforms.linux ++ lib.platforms.darwin ++ lib.platforms.windows ++ lib.platforms.freebsd;
+      lib.platforms.linux
+      ++ lib.platforms.darwin
+      ++ lib.platforms.windows
+      ++ lib.platforms.cygwin
+      ++ lib.platforms.freebsd;
     mainProgram = executable;
     teams = [ lib.teams.python ];
     # static build on x86_64-darwin/aarch64-darwin breaks with:
diff --git a/pkgs/development/interpreters/python/cpython/fix-cygwin-build.patch b/pkgs/development/interpreters/python/cpython/fix-cygwin-build.patch
new file mode 100644
index 000000000000..117b6807a33e
--- /dev/null
+++ b/pkgs/development/interpreters/python/cpython/fix-cygwin-build.patch
@@ -0,0 +1,145 @@
+diff --git a/Makefile.pre.in b/Makefile.pre.in
+index a7dc9709d62..c37f735b676 100644
+--- a/Makefile.pre.in
++++ b/Makefile.pre.in
+@@ -43,6 +43,7 @@ SOABI=		@SOABI@
+ ABIFLAGS=	@ABIFLAGS@
+ ABI_THREAD=	@ABI_THREAD@
+ LDVERSION=	@LDVERSION@
++BLIBPYTHON=@BLIBPYTHON@
+ LIBPYTHON=@LIBPYTHON@
+ GITVERSION=	@GITVERSION@
+ GITTAG=		@GITTAG@
+diff --git a/Misc/python.pc.in b/Misc/python.pc.in
+index 027dba38585..6414141e15e 100644
+--- a/Misc/python.pc.in
++++ b/Misc/python.pc.in
+@@ -9,5 +9,5 @@ Description: Build a C extension for Python
+ Requires:
+ Version: @VERSION@
+ Libs.private: @LIBS@
+-Libs: -L${libdir} @LIBPYTHON@
++Libs: @LIBPYTHON@
+ Cflags: -I${includedir}/python@VERSION@@ABIFLAGS@
+diff --git a/Modules/makesetup b/Modules/makesetup
+index 8bb971b152a..cedc9ce6471 100755
+--- a/Modules/makesetup
++++ b/Modules/makesetup
+@@ -274,7 +274,7 @@ sed -e 's/[ 	]*#.*//' -e '/^[ 	]*$/d' |
+ 				;;
+ 			esac
+ 			rule="$file: $objs"
+-			rule="$rule; \$(BLDSHARED) $objs $libs \$(LIBPYTHON) -o $file"
++			rule="$rule; \$(BLDSHARED) $objs $libs \$(BLIBPYTHON) -o $file"
+ 			echo "$rule" >>$rulesf
+ 		done
+ 	done
+diff --git a/Modules/timemodule.c b/Modules/timemodule.c
+index 49626d32fd3..fd741628894 100644
+--- a/Modules/timemodule.c
++++ b/Modules/timemodule.c
+@@ -187,7 +187,7 @@ time_clockid_converter(PyObject *obj, clockid_t *p)
+ {
+ #ifdef _AIX
+     long long clk_id = PyLong_AsLongLong(obj);
+-#elif defined(__DragonFly__)
++#elif defined(__DragonFly__) || defined(__CYGWIN__)
+     long clk_id = PyLong_AsLong(obj);
+ #else
+     int clk_id = PyLong_AsInt(obj);
+diff --git a/Python/dynload_shlib.c b/Python/dynload_shlib.c
+index 5a37a83805b..3b6dec254ed 100644
+--- a/Python/dynload_shlib.c
++++ b/Python/dynload_shlib.c
+@@ -36,6 +36,10 @@
+ 
+ const char *_PyImport_DynLoadFiletab[] = {
+ #ifdef __CYGWIN__
++    "." SOABI ".dll",
++#ifdef ALT_SOABI
++    "." ALT_SOABI ".dll",
++#endif
+     ".dll",
+ #else  /* !__CYGWIN__ */
+     "." SOABI ".so",
+diff --git a/configure.ac b/configure.ac
+index 597a44b331a..e271a9bfdf0 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -325,7 +325,7 @@ then
+ 		ac_sys_system=Linux
+ 		;;
+ 	*-*-cygwin*)
+-		ac_sys_system=Cygwin
++		ac_sys_system=CYGWIN
+ 		;;
+ 	*-apple-ios*)
+ 		ac_sys_system=iOS
+@@ -3540,8 +3540,8 @@ then
+ 			dnl not implemented yet
+ 		]);;
+ 	CYGWIN*)
+-		LDSHARED="gcc -shared -Wl,--enable-auto-image-base"
+-		LDCXXSHARED="g++ -shared -Wl,--enable-auto-image-base";;
++		LDSHARED='$(CC) -shared -Wl,--enable-auto-image-base'
++		LDCXXSHARED='$(CXX) -shared -Wl,--enable-auto-image-base';;
+ 	*)	LDSHARED="ld";;
+ 	esac
+ fi
+@@ -6307,26 +6307,6 @@ AC_MSG_CHECKING([LDVERSION])
+ LDVERSION='$(VERSION)$(ABIFLAGS)'
+ AC_MSG_RESULT([$LDVERSION])
+ 
+-# Configure the flags and dependencies used when compiling shared modules.
+-# Do not rename LIBPYTHON - it's accessed via sysconfig by package build
+-# systems (e.g. Meson) to decide whether to link extension modules against
+-# libpython.
+-AC_SUBST([MODULE_DEPS_SHARED])
+-AC_SUBST([LIBPYTHON])
+-MODULE_DEPS_SHARED='$(MODULE_DEPS_STATIC) $(EXPORTSYMS)'
+-LIBPYTHON=''
+-
+-# On Android and Cygwin the shared libraries must be linked with libpython.
+-if test "$PY_ENABLE_SHARED" = "1" && ( test -n "$ANDROID_API_LEVEL" || test "$MACHDEP" = "cygwin"); then
+-  MODULE_DEPS_SHARED="$MODULE_DEPS_SHARED \$(LDLIBRARY)"
+-  LIBPYTHON="\$(BLDLIBRARY)"
+-fi
+-
+-# On iOS the shared libraries must be linked with the Python framework
+-if test "$ac_sys_system" = "iOS"; then
+-  MODULE_DEPS_SHARED="$MODULE_DEPS_SHARED \$(PYTHONFRAMEWORKDIR)/\$(PYTHONFRAMEWORK)"
+-fi
+-
+ 
+ AC_SUBST([BINLIBDEST])
+ BINLIBDEST='$(LIBDIR)/python$(VERSION)$(ABI_THREAD)'
+@@ -6368,6 +6348,29 @@ else
+ fi
+ AC_SUBST([LIBPL])
+ 
++# Configure the flags and dependencies used when compiling shared modules.
++# Do not rename LIBPYTHON - it's accessed via sysconfig by package build
++# systems (e.g. Meson) to decide whether to link extension modules against
++# libpython.
++AC_SUBST([MODULE_DEPS_SHARED])
++AC_SUBST([BLIBPYTHON])
++AC_SUBST([LIBPYTHON])
++MODULE_DEPS_SHARED='$(MODULE_DEPS_STATIC) $(EXPORTSYMS)'
++BLIBPYTHON=''
++LIBPYTHON=''
++
++# On Android and Cygwin the shared libraries must be linked with libpython.
++if test "$PY_ENABLE_SHARED" = "1" && ( test -n "$ANDROID_API_LEVEL" || test "$MACHDEP" = "cygwin"); then
++MODULE_DEPS_SHARED="$MODULE_DEPS_SHARED \$(LDLIBRARY)"
++BLIBPYTHON="\$(BLDLIBRARY)"
++LIBPYTHON="-L\"$prefix\"/${PLATLIBDIR}/python${VERSION}${ABI_THREAD}/config-${VERSION}${ABIFLAGS}${PLATFORM_TRIPLET+-$PLATFORM_TRIPLET} -lpython${VERSION}${ABIFLAGS}"
++fi
++
++# On iOS the shared libraries must be linked with the Python framework
++if test "$ac_sys_system" = "iOS"; then
++  MODULE_DEPS_SHARED="$MODULE_DEPS_SHARED \$(PYTHONFRAMEWORKDIR)/\$(PYTHONFRAMEWORK)"
++fi
++
+ # Check for --with-wheel-pkg-dir=PATH
+ AC_SUBST([WHEEL_PKG_DIR])
+ WHEEL_PKG_DIR=""
