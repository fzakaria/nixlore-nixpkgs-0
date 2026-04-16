From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.afdko: 4.0.2 -> 5.0.1
Date: Thu, 16 Apr 2026 21:50:04 +0000
Message-ID: <510112.c4263642029@nixpkgs.nixlore.dev>
In-Reply-To: <510112@nixpkgs.nixlore.dev>
References: <510112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510112#issuecomment-4263642029
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am really bad at CMake and it is not the nicest thing to work with, so I asked Gemini to help me a bit and then verified the results to not just dump out stupid ideas:


```
The Fix: Move the find_package to the Top Level

To make LibXml2::LibXml2 available to the entire project (including c/shared and _internal), you should call find_package in the root CMakeLists.txt.
```

which translates to this hack:

```diff
diff --git a/pkgs/development/python-modules/afdko/default.nix b/pkgs/development/python-modules/afdko/default.nix
index b4e3b6bfea2a..fddd8646df5d 100644
--- a/pkgs/development/python-modules/afdko/default.nix
+++ b/pkgs/development/python-modules/afdko/default.nix
@@ -37,6 +37,15 @@
     hash = "sha256:sha256-1nUc2p4+BloHwT8Esnu/DZC14DA+XhKsFt8C9O2cZ+A=";
   };
 
+  postPatch = ''
+    substituteInPlace third_party/LibXml2/CMakeLists.txt \
+      --replace-fail 'list(APPEND fetch_content_args FIND_PACKAGE_ARGS CONFIG)' 'list(APPEND fetch_content_args FIND_PACKAGE_ARGS)'
+
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'cmake_minimum_required(VERSION 3.16)' "cmake_minimum_required(VERSION 3.16)
+    find_package(LibXml2 REQUIRED)"
+  '';
+
   build-system = [
     cmake
     cython
diff --git a/pkgs/development/python-modules/afdko/use-dynamic-system-antlr4-runtime.patch b/pkgs/development/python-modules/afdko/use-dynamic-system-antlr4-runtime.patch
index 26158110e0e2..df574f96d89c 100644
--- a/pkgs/development/python-modules/afdko/use-dynamic-system-antlr4-runtime.patch
+++ b/pkgs/development/python-modules/afdko/use-dynamic-system-antlr4-runtime.patch
@@ -24,16 +24,3 @@ index 7e281af9..f7100558 100644
  
  if ( CMAKE_COMPILER_IS_GNUCC )
          set_property(TARGET hotconv APPEND PROPERTY
-diff --git a/c/shared/CMakeLists.txt b/c/shared/CMakeLists.txt
-index b98839b9..41f5f09e 100644
---- a/c/shared/CMakeLists.txt
-+++ b/c/shared/CMakeLists.txt
-@@ -125,7 +125,7 @@ add_library(shared OBJECT
- target_include_directories(shared
-     PRIVATE resource
-     PUBLIC include ${CMAKE_BINARY_DIR}/c/shared)
--target_link_libraries(shared PUBLIC LibXml2::LibXml2)
-+target_link_libraries(shared PUBLIC LibXml2::LibXml2 shared)
- 
- if(NOT ${CMAKE_GENERATOR} MATCHES "Xcode.*")
-   set_property(SOURCE absfont/absfont.cpp PROPERTY
```


and then we get further:

```
https://cache.nixos.org/j5lwaghf9rd2jckg7j3jpkdn6kqnng3m.narinfo
https://cache.nixos.org/lfkk7h6bx95x315n5bqhgcqy4q195fnc.narinfo
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix {"action":"setPhase","phase":"unpackPhase"}
unpacking source archive /nix/store/8qs138n3v3l25c1bllfac4r3qgirraxj-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/third_party/antlr4cpp/CMakeLists.txt"
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
applying patch /nix/store/byw646avs2ghy30irwa3yspclmh6qbg2-dont-fetch-third-party-libs.patch
patching file third_party/LibXml2/CMakeLists.txt
applying patch /nix/store/gxvwz5gcmjfm3p6lnrckg0c1n98qinng-use-dynamic-system-antlr4-runtime.patch
patching file CMakeLists.txt
patching file c/addfeatures/hotconv/CMakeLists.txt
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {"action":"setPhase","phase":"updateAutotoolsGnuConfigScriptsPhase"}
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
no configure script, doing nothing
Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 5.0.0
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
[1m* Getting build dependencies for wheel...[0m
[1m* Building wheel...[0m
[32m*** [1mscikit-build-core 0.11.6[0m using [34mCMake 4.1.2[39m[0m [31m(wheel)[0m
[32m***[0m [1mConfiguring CMake...[0m
loading initial cache file /build/tmp1xvzfsj3/build/CMakeInit.txt
-- Found LibXml2: /nix/store/68k9qw8vj08x2ywdz91rzga95dhyhmmh-libxml2-2.15.1/lib/libxml2.so (found version "2.15.1")
-- The C compiler identification is GNU 15.2.0
-- The CXX compiler identification is GNU 15.2.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Build type is Release
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Found Python: /nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/bin/python3.13 (found version "3.13.12") found components: Interpreter Development.Module
-- Version from scikit-build-core: 5.0.0
-- Looking for floor in m
-- Looking for floor in m - found
-- Configuring done (1.6s)
-- Generating done (0.1s)
-- Build files have been written to: /build/tmp1xvzfsj3/build
[32m***[0m [1mBuilding project with [34mNinja[39m...[0m
[12/153] Building CXX object c/shared/CMakeFiles/shared.dir/cffwrite/cffwrite_sindex.cpp.o[K
[31mFAILED: [code=1] [0mc/shared/CMakeFiles/shared.dir/cffwrite/cffwrite_sindex.cpp.o 
/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/g++  -I/build/source/c/shared/resource -I/build/source/c/shared/include -I/build/tmp1xvzfsj3/build/c/shared -isystem /nix/store/ckl2r5ra5w19q0j0b64i4rwczfqlmf16-libxml2-2.15.1-dev/include/libxml2 -O3 -DNDEBUG -std=gnu++17 -fPIC -MD -MT c/shared/CMakeFiles/shared.dir/cffwrite/cffwrite_sindex.cpp.o -MF c/shared/CMakeFiles/shared.dir/cffwrite/cffwrite_sindex.cpp.o.d -o c/shared/CMakeFiles/shared.dir/cffwrite/cffwrite_sindex.cpp.o -c /build/source/c/shared/cffwrite/cffwrite_sindex.cpp
In file included from /build/source/c/shared/include/ctlshare.h:21,
                 from /build/source/c/shared/include/cffwrite.h:11,
                 from /build/source/c/shared/cffwrite/cffwrite_share.h:10,
                 from /build/source/c/shared/cffwrite/cffwrite_sindex.h:13,
                 from /build/source/c/shared/cffwrite/cffwrite_sindex.cpp:6:
/build/source/c/shared/cffwrite/cffwrite_sindex.cpp: In function ‘SRI cfwSindexAddString(cfwCtx, const char*)’:
/build/source/c/shared/include/supportdefines.h:58:36: error: format not a string literal and no format arguments [-Werror=format-security]
   58 | #define STRCPY_S(d, ds, s) snprintf(d, ds, s)
      |                            ~~~~~~~~^~~~~~~~~~
/build/source/c/shared/cffwrite/cffwrite_sindex.cpp:153:9: note: in expansion of macro ‘STRCPY_S’
  153 |         STRCPY_S(dnaEXTEND(h->strings, (long)stringLen), stringLen, str);
      |         ^~~~~~~~
cc1plus: some warnings being treated as errors
[13/153] Building CXX object c/shared/CMakeFiles/shared.dir/cffwrite/cffwrite_dict.cpp.o[K
[31mFAILED: [code=1] [0mc/shared/CMakeFiles/shared.dir/cffwrite/cffwrite_dict.cpp.o 
/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/g++  -I/build/source/c/shared/resource -I/build/source/c/shared/include -I/build/tmp1xvzfsj3/build/c/shared -isystem /nix/store/ckl2r5ra5w19q0j0b64i4rwczfqlmf16-libxml2-2.15.1-dev/include/libxml2 -O3 -DNDEBUG -std=gnu++17 -fPIC -MD -MT c/shared/CMakeFiles/shared.dir/cffwrite/cffwrite_dict.cpp.o -MF c/shared/CMakeFiles/shared.dir/cffwrite/cffwrite_dict.cpp.o.d -o c/shared/CMakeFiles/shared.dir/cffwrite/cffwrite_dict.cpp.o -c /build/source/c/shared/cffwrite/cffwrite_dict.cpp
In file included from /build/source/c/shared/include/ctlshare.h:21,
                 from /build/source/c/shared/include/cffwrite.h:11,
                 from /build/source/c/shared/cffwrite/cffwrite_share.h:10,
                 from /build/source/c/shared/cffwrite/cffwrite_dict.h:12,
                 from /build/source/c/shared/cffwrite/cffwrite_dict.cpp:9:
/build/source/c/shared/cffwrite/cffwrite_dict.cpp: In function ‘void saveFSType(cfwCtx, abfTopDict*)’:
/build/source/c/shared/include/supportdefines.h:58:36: error: format not a string literal and no format arguments [-Werror=format-security]
   58 | #define STRCPY_S(d, ds, s) snprintf(d, ds, s)
      |                            ~~~~~~~~^~~~~~~~~~
/build/source/c/shared/cffwrite/cffwrite_dict.cpp:79:9: note: in expansion of macro ‘STRCPY_S’
   79 |         STRCPY_S(dnaEXTEND(h->tmp, (long)postscriptLen),
      |         ^~~~~~~~
/build/source/c/shared/cffwrite/cffwrite_dict.cpp:88:67: error: format not a string literal and no format arguments [-Werror=format-security]
   88 |     STRCPY_S(dnaEXTEND(h->tmp, (long)bufStringLen), bufStringLen, buf);
      |                                                                   ^~~
/build/source/c/shared/include/supportdefines.h:58:44: note: in definition of macro ‘STRCPY_S’
   58 | #define STRCPY_S(d, ds, s) snprintf(d, ds, s)
      |                                            ^
/build/source/c/shared/cffwrite/cffwrite_dict.cpp: In function ‘void saveOrigFontType(cfwCtx, abfTopDict*)’:
/build/source/c/shared/include/supportdefines.h:58:36: error: format not a string literal and no format arguments [-Werror=format-security]
   58 | #define STRCPY_S(d, ds, s) snprintf(d, ds, s)
      |                            ~~~~~~~~^~~~~~~~~~
/build/source/c/shared/cffwrite/cffwrite_dict.cpp:163:9: note: in expansion of macro ‘STRCPY_S’
  163 |         STRCPY_S(dnaEXTEND(h->tmp, (long)postscriptLen),
      |         ^~~~~~~~
/build/source/c/shared/cffwrite/cffwrite_dict.cpp:173:71: error: format not a string literal and no format arguments [-Werror=format-security]
  173 |         STRCPY_S(dnaEXTEND(h->tmp, (long)bufStringLen), bufStringLen, buf);
      |                                                                       ^~~
/build/source/c/shared/include/supportdefines.h:58:44: note: in definition of macro ‘STRCPY_S’
   58 | #define STRCPY_S(d, ds, s) snprintf(d, ds, s)
      |                                            ^
cc1plus: some warnings being treated as errors
[21/153] Building CXX object c/shared/CMakeFiles/shared.dir/cffread_abs.cpp.o[K
[31mFAILED: [code=1] [0mc/shared/CMakeFiles/shared.dir/cffread_abs.cpp.o 
/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/g++  -I/build/source/c/shared/resource -I/build/source/c/shared/include -I/build/tmp1xvzfsj3/build/c/shared -isystem /nix/store/ckl2r5ra5w19q0j0b64i4rwczfqlmf16-libxml2-2.15.1-dev/include/libxml2 -O3 -DNDEBUG -std=gnu++17 -fPIC -MD -MT c/shared/CMakeFiles/shared.dir/cffread_abs.cpp.o -MF c/shared/CMakeFiles/shared.dir/cffread_abs.cpp.o.d -o c/shared/CMakeFiles/shared.dir/cffread_abs.cpp.o -c /build/source/c/shared/cffread_abs.cpp
In file included from /build/source/c/shared/include/ctlshare.h:21,
                 from /build/source/c/shared/include/cffread_abs.h:11,
                 from /build/source/c/shared/cffread_abs.cpp:9:
/build/source/c/shared/cffread_abs.cpp: In function ‘void addString(cfrCtx, strPtrArray*, abfString*, const char*)’:
/build/source/c/shared/include/supportdefines.h:58:36: error: format not a string literal and no format arguments [-Werror=format-security]
   58 | #define STRCPY_S(d, ds, s) snprintf(d, ds, s)
      |                            ~~~~~~~~^~~~~~~~~~
/build/source/c/shared/cffread_abs.cpp:2408:5: note: in expansion of macro ‘STRCPY_S’
 2408 |     STRCPY_S(&h->string.buf.array[offset], len + 1, str);
      |     ^~~~~~~~
cc1plus: some warnings being treated as errors
ninja: build stopped: subcommand failed.
[31m
[1m***[0m [31mCMake build failed[0m

[91mERROR[0m Backend subprocess exited when trying to invoke build_wheel
```
