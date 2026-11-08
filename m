From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pypy: 7.3.19 -> 8.0.1
Date: Sun, 08 Nov 2026 15:35:30 +0000
Message-ID: <584977.patch.468fcbeea6d8@nixpkgs.nixlore.dev>
In-Reply-To: <584977@nixpkgs.nixlore.dev>
References: <584977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584977/commits/468fcbeea6d80879fb6e9dccfc4c5cb57019f711
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/default.nix           |  87 +++++++--------
 .../python/pypy/darwin_version_min.patch      |   7 +-
 .../interpreters/python/pypy/default.nix      | 103 ++++++------------
 .../pypy/dont_fetch_vendored_deps_3.patch     |  12 ++
 .../interpreters/python/pypy/prebuilt.nix     |   6 +-
 .../interpreters/python/pypy/prebuilt_2_7.nix |  17 +--
 .../python/pypy/tk_tcl_paths.patch            |   6 +-
 pkgs/top-level/all-packages.nix               |   6 +-
 8 files changed, 105 insertions(+), 139 deletions(-)
 create mode 100644 pkgs/development/interpreters/python/pypy/dont_fetch_vendored_deps_3.patch

diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index 0583c54f97c5..1609b7bb2357 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -119,43 +119,43 @@
     pypy27 = callPackage ./pypy {
       self = __splicedPackages.pypy27;
       sourceVersion = {
-        major = "7";
-        minor = "3";
-        patch = "19";
+        major = "8";
+        minor = "0";
+        patch = "1";
       };
 
-      hash = "sha256-hwPNywH5+Clm3UO2pgGPFAOZ21HrtDwSXB+aIV57sAM=";
+      hash = "sha256-E5fDA8Rv226ygJE3dmi/K/iZCf31gk3+Bn+bR9oxhEo=";
       pythonVersion = "2.7";
       db = db.override { dbmSupport = !stdenv.hostPlatform.isDarwin; };
       python = __splicedPackages.pythonInterpreters.pypy27_prebuilt;
       inherit passthruFun;
     };
 
-    pypy310 = callPackage ./pypy {
-      self = __splicedPackages.pypy310;
+    pypy311 = callPackage ./pypy {
+      self = __splicedPackages.pypy311;
       sourceVersion = {
-        major = "7";
-        minor = "3";
-        patch = "19";
+        major = "8";
+        minor = "0";
+        patch = "1";
       };
 
-      hash = "sha256-p8IpMLkY9Ahwhl7Yp0FH9ENO+E09bKKzweupNV1JKcg=";
-      pythonVersion = "3.10";
+      hash = "sha256-fl8oAe6H1S+03glvtlC8pNVgXNi1/ieNulUAAZ+jc54=";
+      pythonVersion = "3.11";
       db = db.override { dbmSupport = !stdenv.hostPlatform.isDarwin; };
       python = __splicedPackages.pypy27;
       inherit passthruFun;
     };
 
-    pypy311 = callPackage ./pypy {
-      self = __splicedPackages.pypy311;
+    pypy312 = callPackage ./pypy {
+      self = __splicedPackages.pypy312;
       sourceVersion = {
-        major = "7";
-        minor = "3";
-        patch = "20";
+        major = "8";
+        minor = "0";
+        patch = "1";
       };
 
-      hash = "sha256-d4bdp2AAPi6nQJwQN+UCAMV47EJ84CRaxM11hxCyBvs=";
-      pythonVersion = "3.11";
+      hash = "sha256-nVyC051ZDcBGd/RyFziyHWcFcM3JgkwAODa6/ThVbNo=";
+      pythonVersion = "3.12";
       db = db.override { dbmSupport = !stdenv.hostPlatform.isDarwin; };
       python = __splicedPackages.pypy27;
       inherit passthruFun;
@@ -165,61 +165,62 @@
       # Not included at top-level
       self = __splicedPackages.pythonInterpreters.pypy27_prebuilt;
       sourceVersion = {
-        major = "7";
-        minor = "3";
-        patch = "19";
+        major = "8";
+        minor = "0";
+        patch = "1";
       };
 
       hash =
         {
-          aarch64-linux = "sha256-/onU/UrxP3bf5zFZdQA1GM8XZSDjzOwVRKiNF09QkQ4=";
-          x86_64-linux = "sha256-04RFUIwurxTrs4DZwd7TIcXr6uMcfmaAAXPYPLjd9CM=";
-          aarch64-darwin = "sha256-KHgOC5CK1ttLTglvQjcSS+eezJcxlG2EDZyHSetnp1k=";
+          aarch64-linux = "sha256-q9W9YB/FrxQ6gNAsUrXwmPAJb5sHkxQDU+Xj1Dlna4U=";
+          x86_64-linux = "sha256-eGdM35XrTLHdWptopwIAOHERyylGf4pHKrfPB6JRZTw=";
+          aarch64-darwin = "sha256-jZ9dm0QLtIht8H9eUDi4eYXiuXfcBIdj1mmfp7cYaxk=";
         }
         .${stdenv.system};
       pythonVersion = "2.7";
       inherit passthruFun;
     };
 
-    pypy310_prebuilt = callPackage ./pypy/prebuilt.nix {
+    pypy311_prebuilt = callPackage ./pypy/prebuilt.nix {
       # Not included at top-level
-      self = __splicedPackages.pythonInterpreters.pypy310_prebuilt;
+      self = __splicedPackages.pythonInterpreters.pypy311_prebuilt;
       sourceVersion = {
-        major = "7";
-        minor = "3";
-        patch = "19";
+        major = "8";
+        minor = "0";
+        patch = "1";
       };
       hash =
         {
-          aarch64-linux = "sha256-ryeliRePERmOIkSrZcpRBjC6l8Ex18zEAh61vFjef1c=";
-          x86_64-linux = "sha256-xzrCzCOArJIn/Sl0gr8qPheoBhi6Rtt1RNU1UVMh7B4=";
-          aarch64-darwin = "sha256-PbigP8SWFkgBZGhE1/OxK6oK2zrZoLfLEkUhvC4WijY=";
+          aarch64-linux = "sha256-W1aOFRXe5G31jJhE26lZIcad/Z846/ng8JHKrV4QzQw=";
+          x86_64-linux = "sha256-cGllvPNydSumna/VnYYOUbwvrbsPikfOw0JhJdcFjOs=";
+          aarch64-darwin = "sha256-uDkmip6vQdKOTcC+IPIgHhgSGzHcnryLwZ0UDZ00vGw=";
         }
         .${stdenv.system};
-      pythonVersion = "3.10";
+      pythonVersion = "3.11";
       inherit passthruFun;
     };
 
-    pypy311_prebuilt = callPackage ./pypy/prebuilt.nix {
+    pypy312_prebuilt = callPackage ./pypy/prebuilt.nix {
       # Not included at top-level
-      self = __splicedPackages.pythonInterpreters.pypy311_prebuilt;
+      self = __splicedPackages.pythonInterpreters.pypy312_prebuilt;
       sourceVersion = {
-        major = "7";
-        minor = "3";
-        patch = "19";
+        major = "8";
+        minor = "0";
+        patch = "1";
       };
       hash =
         {
-          aarch64-linux = "sha256-EyB9v4HOJOltp2CxuGNie3e7ILH7TJUZHgKgtyOD33Q=";
-          x86_64-linux = "sha256-kXfZ4LuRsF+SHGQssP9xoPNlO10ppC1A1qB4wVt1cg8=";
-          aarch64-darwin = "sha256-dwTg1TAuU5INMtz+mv7rEENtTJQjPogwz2A6qVWoYcE=";
+          aarch64-linux = "sha256-TdlhH3gvCXT/0ltSESC0KXBJ2uwFo87FaY28YCLHT7k=";
+          x86_64-linux = "sha256-ru0neXd3KW2clOU736YIgEaW29T/nyITADzOBk7kbvg=";
+          aarch64-darwin = "sha256-wQuurkphBjoRg8TuToMkdlunNqOYAyNlTvsx558VFNs=";
         }
         .${stdenv.system};
-      pythonVersion = "3.11";
+      pythonVersion = "3.12";
       inherit passthruFun;
     };
   }
   // lib.optionalAttrs config.allowAliases {
-    pypy39_prebuilt = throw "pypy 3.9 has been removed, use pypy 3.10 instead"; # Added 2025-01-03
+    pypy39_prebuilt = throw "pypy 3.9 has been removed, use pypy 3.11 instead"; # Added 2025-01-03
+    pypy310_prebuilt = throw "pypy 3.10 has been removed, use pypy 3.11 instead"; # Added 2026-11-08
   }
 )
diff --git a/pkgs/development/interpreters/python/pypy/darwin_version_min.patch b/pkgs/development/interpreters/python/pypy/darwin_version_min.patch
index 18b5726ce13d..9077f3c3269a 100644
--- a/pkgs/development/interpreters/python/pypy/darwin_version_min.patch
+++ b/pkgs/development/interpreters/python/pypy/darwin_version_min.patch
@@ -2,7 +2,7 @@ diff --git a/rpython/translator/platform/darwin.py b/rpython/translator/platform
 index 8c824a8459..f407fb6c07 100644
 --- a/rpython/translator/platform/darwin.py
 +++ b/rpython/translator/platform/darwin.py
-@@ -26,12 +26,12 @@ class Darwin(posix.BasePosix):
+@@ -26,7 +26,7 @@ class Darwin(posix.BasePosix):
      standalone_only = ('-mdynamic-no-pic',)
      shared_only = ()
  
@@ -11,7 +11,10 @@ index 8c824a8459..f407fb6c07 100644
      cflags = ('-O3',
                '-fomit-frame-pointer',
                # The parser turns 'const char *const *includes' into 'const const char **includes'
-               '-Wno-duplicate-decl-specifier',
+@@ -32,8 +32,8 @@
+               # library and pthread_jit_write_protect_np only runs on arm64
+               # (always macOS 11+), so silence -Wunguarded-availability-new.
+               '-Wno-unguarded-availability-new',
 -              DARWIN_VERSION_MIN,)
 +              )
  
diff --git a/pkgs/development/interpreters/python/pypy/default.nix b/pkgs/development/interpreters/python/pypy/default.nix
index 01af9e249839..00901a4622f7 100644
--- a/pkgs/development/interpreters/python/pypy/default.nix
+++ b/pkgs/development/interpreters/python/pypy/default.nix
@@ -44,8 +44,7 @@ assert zlibSupport -> zlib != null;
 
 let
   isPy3k = (lib.versions.major pythonVersion) == "3";
-  isPy38OrNewer = lib.versionAtLeast pythonVersion "3.8";
-  isPy39OrNewer = lib.versionAtLeast pythonVersion "3.9";
+  isPy311 = pythonVersion == "3.11";
   passthru = passthruFun rec {
     inherit
       self
@@ -55,10 +54,8 @@ let
       ;
     implementation = "pypy";
     libPrefix = "pypy${pythonVersion}";
-    executable = "pypy${
-      if isPy39OrNewer then lib.versions.majorMinor pythonVersion else lib.optionalString isPy3k "3"
-    }";
-    sitePackages = "${lib.optionalString isPy38OrNewer "lib/${libPrefix}/"}site-packages";
+    executable = "pypy${lib.optionalString isPy3k (lib.versions.majorMinor pythonVersion)}";
+    sitePackages = "${lib.optionalString isPy3k "lib/${libPrefix}/"}site-packages";
     hasDistutilsCxxPatch = false;
     inherit pythonAttr;
 
@@ -82,8 +79,11 @@ with passthru;
 stdenv.mkDerivation rec {
   inherit pname version;
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchurl {
-    url = "https://downloads.python.org/pypy/pypy${pythonVersion}-v${version}-src.tar.bz2";
+    url = "https://downloads.python.org/pypy/pypy${pythonVersion}-v${version}-src.tar.gz";
     inherit hash;
   };
 
@@ -144,7 +144,7 @@ stdenv.mkDerivation rec {
     };
 
   patches = [
-    ./dont_fetch_vendored_deps.patch
+    (if isPy3k then ./dont_fetch_vendored_deps_3.patch else ./dont_fetch_vendored_deps.patch)
 
     (replaceVars ./tk_tcl_paths.patch {
       inherit tk tcl;
@@ -207,7 +207,7 @@ stdenv.mkDerivation rec {
     cp -R {include,lib_pypy,lib-python} $out
     install -Dm755 lib${executable}-c${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/
     install -Dm755 ${executable}-c $out/bin/${executable}
-    ${lib.optionalString isPy39OrNewer "ln -s $out/bin/${executable} $out/bin/pypy3"}
+    ${lib.optionalString isPy3k "ln -s $out/bin/${executable} $out/bin/pypy3"}
 
     # other packages expect to find stuff according to libPrefix
     ln -s $out/include $out/include/${libPrefix}
@@ -216,7 +216,7 @@ stdenv.mkDerivation rec {
 
     # Include a sitecustomize.py file
     cp ${../sitecustomize.py} $out/${
-      if isPy38OrNewer then sitePackages else "lib/${libPrefix}/${sitePackages}"
+      if isPy3k then sitePackages else "lib/${libPrefix}/${sitePackages}"
     }/sitecustomize.py
 
     runHook postInstall
@@ -248,7 +248,7 @@ stdenv.mkDerivation rec {
 
   setupHook = python-setup-hook sitePackages;
 
-  # TODO: Investigate why so many tests are failing.
+  doCheck = true;
   checkPhase =
     let
       disabledTests = [
@@ -279,80 +279,39 @@ stdenv.mkDerivation rec {
         # warning-to-error test policy
         "test___all__"
         # fail for multiple reasons, TODO: investigate
-        "test__opcode"
-        "test_ast"
-        "test_audit"
-        "test_builtin"
-        "test_c_locale_coercion"
-        "test_call"
-        "test_class"
-        "test_cmd_line"
-        "test_cmd_line_script"
-        "test_code"
         "test_code_module"
-        "test_codeop"
         "test_compile"
+        "test_complex"
         "test_coroutines"
         "test_cprofile"
         "test_ctypes"
-        "test_embed"
-        "test_exceptions"
-        "test_extcall"
+        "test_eof"
+        "test_exception_group"
+        "test_fractions"
         "test_frame"
         "test_generators"
-        "test_grammar"
-        "test_idle"
-        "test_iter"
-        "test_itertools"
-        "test_list"
-        "test_marshal"
-        "test_memoryio"
-        "test_memoryview"
-        "test_metaclass"
-        "test_mmap"
-        "test_multibytecodec"
-        "test_opcache"
-        "test_pdb"
+        "test_genericalias"
+        "test_int"
+        "test_lzma"
+        "test_module"
         "test_peepholer"
-        "test_positional_only_arg"
-        "test_print"
-        "test_property"
-        "test_pyclbr"
+        "test_pickletools"
+        "test_posix"
+        "test_pydoc"
         "test_range"
-        "test_re"
         "test_readline"
-        "test_regrtest"
-        "test_repl"
-        "test_rlcompleter"
-        "test_signal"
-        "test_sort"
-        "test_source_encoding"
+        "test_reprlib"
         "test_ssl"
-        "test_string_literals"
-        "test_structseq"
         "test_subprocess"
-        "test_super"
-        "test_support"
-        "test_syntax"
-        "test_sys"
-        "test_sys_settrace"
-        "test_tcl"
-        "test_termios"
-        "test_threading"
+        "test_sys_setprofile"
+        "test_tokenize"
         "test_trace"
-        "test_tty"
-        "test_unpack_ex"
-        "test_utf8_mode"
-        "test_weakref"
-        "test_capi"
-        "test_concurrent_futures"
-        "test_dataclasses"
-        "test_doctest"
-        "test_future_stmt"
-        "test_importlib"
-        "test_inspect"
-        "test_pydoc"
+        "test_type_cache"
+        "test_type_comments"
+        "test_unicodedata"
         "test_warnings"
+        "test_with"
+        "test_importlib"
       ];
     in
     ''
@@ -360,6 +319,8 @@ stdenv.mkDerivation rec {
       export TERM="xterm";
       export HOME="$TMPDIR";
 
+      # Some test setup code fails on first run => run one small test first
+      ${pythonForPypy.interpreter} ./pypy/test_all.py --pypy=./${executable}-c -k 'test_abc' lib-python || true
       ${pythonForPypy.interpreter} ./pypy/test_all.py --pypy=./${executable}-c -k 'not (${lib.concatStringsSep " or " disabledTests})' lib-python
     '';
 
diff --git a/pkgs/development/interpreters/python/pypy/dont_fetch_vendored_deps_3.patch b/pkgs/development/interpreters/python/pypy/dont_fetch_vendored_deps_3.patch
new file mode 100644
index 000000000000..48665aa29b9a
--- /dev/null
+++ b/pkgs/development/interpreters/python/pypy/dont_fetch_vendored_deps_3.patch
@@ -0,0 +1,12 @@
+diff -ur a/lib_pypy/pypy_tools/build_cffi_imports.py b/lib_pypy/pypy_tools/build_cffi_imports.py
+--- a/lib_pypy/pypy_tools/build_cffi_imports.py	2021-04-12 01:11:48.000000000 -0400
++++ b/lib_pypy/pypy_tools/build_cffi_imports.py	2021-07-16 06:37:03.000000000 -0400
+@@ -310,6 +310,8 @@
+ 
+         print('*', ' '.join(args), file=sys.stderr)
+         if embed_dependencies and key in cffi_dependencies:
++            print("Nixpkgs: skipping fetching/building dependency", key)
++        elif False:
+             status, stdout, stderr = _build_dependency(key, env=env)
+             if status != 0: # or key in ("ssl_"):
+                 print("stdout:")
diff --git a/pkgs/development/interpreters/python/pypy/prebuilt.nix b/pkgs/development/interpreters/python/pypy/prebuilt.nix
index 685d9e194d67..3b41954ab408 100644
--- a/pkgs/development/interpreters/python/pypy/prebuilt.nix
+++ b/pkgs/development/interpreters/python/pypy/prebuilt.nix
@@ -58,9 +58,9 @@ let
   majorVersion = lib.versions.major pythonVersion;
 
   downloadUrls = {
-    aarch64-linux = "https://downloads.python.org/pypy/pypy${pythonVersion}-v${version}-aarch64.tar.bz2";
-    x86_64-linux = "https://downloads.python.org/pypy/pypy${pythonVersion}-v${version}-linux64.tar.bz2";
-    aarch64-darwin = "https://downloads.python.org/pypy/pypy${pythonVersion}-v${version}-macos_arm64.tar.bz2";
+    aarch64-linux = "https://downloads.python.org/pypy/pypy${pythonVersion}-v${version}-aarch64.tar.gz";
+    x86_64-linux = "https://downloads.python.org/pypy/pypy${pythonVersion}-v${version}-linux64.tar.gz";
+    aarch64-darwin = "https://downloads.python.org/pypy/pypy${pythonVersion}-v${version}-macos_arm64.tar.gz";
   };
 
 in
diff --git a/pkgs/development/interpreters/python/pypy/prebuilt_2_7.nix b/pkgs/development/interpreters/python/pypy/prebuilt_2_7.nix
index c19a30815fa7..7424643ecc53 100644
--- a/pkgs/development/interpreters/python/pypy/prebuilt_2_7.nix
+++ b/pkgs/development/interpreters/python/pypy/prebuilt_2_7.nix
@@ -58,9 +58,9 @@ let
   majorVersion = lib.versions.major pythonVersion;
 
   downloadUrls = {
-    aarch64-linux = "https://downloads.python.org/pypy/pypy${pythonVersion}-v${version}-aarch64.tar.bz2";
-    x86_64-linux = "https://downloads.python.org/pypy/pypy${pythonVersion}-v${version}-linux64.tar.bz2";
-    aarch64-darwin = "https://downloads.python.org/pypy/pypy${pythonVersion}-v${version}-macos_arm64.tar.bz2";
+    aarch64-linux = "https://downloads.python.org/pypy/pypy${pythonVersion}-v${version}-aarch64.tar.gz";
+    x86_64-linux = "https://downloads.python.org/pypy/pypy${pythonVersion}-v${version}-linux64.tar.gz";
+    aarch64-darwin = "https://downloads.python.org/pypy/pypy${pythonVersion}-v${version}-macos_arm64.tar.gz";
   };
 
 in
@@ -81,23 +81,12 @@ stdenv.mkDerivation {
     sqlite
     zlib
     stdenv.cc.cc.libgcc or null
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     tcl-8_6
     tk-8_6
   ];
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
 
-  # Only a bootstrap interpreter, so its `tkinter` is never imported. The
-  # tarball bundles the Tcl/Tk it wants but `installPhase` does not keep
-  # `lib/`, so rather than depend on a Tcl this old just to satisfy a module
-  # nobody loads, let the module stay unresolved.
-  autoPatchelfIgnoreMissingDeps = lib.optionals stdenv.hostPlatform.isLinux [
-    "libtcl8.5.so"
-    "libtk8.5.so"
-  ];
-
   installPhase = ''
     runHook preInstall
 
diff --git a/pkgs/development/interpreters/python/pypy/tk_tcl_paths.patch b/pkgs/development/interpreters/python/pypy/tk_tcl_paths.patch
index cf1bcddeba6b..f4f2df34486c 100644
--- a/pkgs/development/interpreters/python/pypy/tk_tcl_paths.patch
+++ b/pkgs/development/interpreters/python/pypy/tk_tcl_paths.patch
@@ -2,7 +2,7 @@
 +++ b/lib_pypy/_tkinter/tklib_build.py
 @@ -17,23 +17,14 @@ elif sys.platform == 'win32':
      incdirs = []
-     linklibs = ['tcl85', 'tk85']
+     linklibs = ['tcl86t', 'tk86t']
      libdirs = []
 -elif sys.platform == 'darwin':
 -    # homebrew
@@ -11,8 +11,8 @@
 -    linklibs = ['tcl8.6', 'tk8.6']
 -    libdirs = []
 -    if homebrew:
--        incdirs.append(homebrew + '/include')
--        libdirs.append(homebrew + '/opt/tcl-tk/lib')
+-        incdirs.append(homebrew + '/opt/tcl-tk@8/include/tcl-tk')
+-        libdirs.append(homebrew + '/opt/tcl-tk@8/lib')
  else:
      # On some Linux distributions, the tcl and tk libraries are
      # stored in /usr/include, so we must check this case also
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e60df8eefe47..396e9ec98d87 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4311,7 +4311,7 @@ with pkgs;
 
   pypy = pypy2;
   pypy2 = pypy27;
-  pypy3 = pypy311;
+  pypy3 = pypy312;
 
   # Python interpreter that is build with all modules, including tkinter.
   # These are for compatibility and should not be used inside Nixpkgs.
@@ -4348,8 +4348,8 @@ with pkgs;
     python316
     python3Minimal
     pypy27
-    pypy310
     pypy311
+    pypy312
     ;
 
   # List of extensions with overrides to apply to all Python package sets.
@@ -4366,8 +4366,8 @@ with pkgs;
   pypy2Packages = pypy2.pkgs;
   pypy27Packages = pypy27.pkgs;
   pypy3Packages = pypy3.pkgs;
-  pypy310Packages = pypy310.pkgs;
   pypy311Packages = pypy311.pkgs;
+  pypy312Packages = pypy312.pkgs;
 
   pythonManylinuxPackages = callPackage ./../development/interpreters/python/manylinux { };
 
