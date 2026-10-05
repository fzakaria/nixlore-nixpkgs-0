From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vg: 1.75.1 -> 1.77.0
Date: Mon, 05 Oct 2026 09:32:30 +0000
Message-ID: <570449.patch.a3b9872bb635@nixpkgs.nixlore.dev>
In-Reply-To: <570449@nixpkgs.nixlore.dev>
References: <570449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570449/commits/a3b9872bb635672abbc086619d28c4512ef8b90d
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/vgteam/vg/releases/tag/v1.77.0
Diff: https://github.com/vgteam/vg/compare/v1.75.1...v1.77.0

Assisted-By: `MiMo-V2.6-Flash Free`
---
 ...rerequisite-for-making-sure-dirs-exi.patch | 68 -------------------
 .../vg/0001-fix-dynamic-openmp-pthread.patch  | 25 +++++++
 pkgs/by-name/vg/vg/package.nix                | 40 ++++++++---
 3 files changed, 57 insertions(+), 76 deletions(-)
 delete mode 100644 pkgs/by-name/vg/vg/0001-Use-order-only-prerequisite-for-making-sure-dirs-exi.patch
 create mode 100644 pkgs/by-name/vg/vg/0001-fix-dynamic-openmp-pthread.patch

diff --git a/pkgs/by-name/vg/vg/0001-Use-order-only-prerequisite-for-making-sure-dirs-exi.patch b/pkgs/by-name/vg/vg/0001-Use-order-only-prerequisite-for-making-sure-dirs-exi.patch
deleted file mode 100644
index 6ab121dadf68..000000000000
--- a/pkgs/by-name/vg/vg/0001-Use-order-only-prerequisite-for-making-sure-dirs-exi.patch
+++ /dev/null
@@ -1,68 +0,0 @@
-From 27023ebb5e5b0fef98682c179889c3a9a799d2ae Mon Sep 17 00:00:00 2001
-From: eljamm <fedi.jamoussi@protonmail.ch>
-Date: Tue, 12 May 2026 18:02:52 +0200
-Subject: [PATCH] Use order-only prerequisite for making sure dirs exist
-
-instead of using `.pre-build` with `-include`, which could cause a
-failure if targets start executing before it finishes.
----
- Makefile | 23 ++++++++++++-----------
- 1 file changed, 12 insertions(+), 11 deletions(-)
-
-diff --git a/Makefile b/Makefile
-index 4436f14..8e66c66 100644
---- a/Makefile
-+++ b/Makefile
-@@ -47,20 +47,21 @@ test: all $(BIN_DIR)/test_libbdsg
- docs:
- 	cd $(DOC_DIR) && $(MAKE) html
- 
--.pre-build:
--	@if [ ! -d $(LIB_DIR) ]; then mkdir -p $(LIB_DIR); fi
--	@if [ ! -d $(OBJ_DIR) ]; then mkdir -p $(OBJ_DIR); fi
--	@if [ ! -d $(BIN_DIR) ]; then mkdir -p $(BIN_DIR); fi
--
--# run .pre-build before we make anything at all.
---include .pre-build
--
- # Make sure to pull in dependency files
- include $(wildcard $(OBJ_DIR)/*.d)
- 
- # Use a fake rule to build .d files, so we don't complain if they don't exist.
- $(OBJ_DIR)/%.d: ;
- 
-+$(OBJ_DIR):
-+	mkdir -p $(OBJ_DIR)
-+
-+$(LIB_DIR):
-+	mkdir -p $(LIB_DIR)
-+
-+$(BIN_DIR):
-+	mkdir -p $(BIN_DIR)
-+
- # Don't delete them.
- .PRECIOUS: $(OBJ_DIR)/%.d
- 
-@@ -69,16 +70,16 @@ $(OBJ_DIR)/%.d: ;
- # Make sure to touch the .o file after the compiler finishes so it is always newer than the .d file
- # Use static pattern rules so the dependency files will not be ignored if the output exists
- # See <https://stackoverflow.com/a/34983297>
--$(OBJS): $(OBJ_DIR)/%.o : $(SRC_DIR)/%.cpp $(OBJ_DIR)/%.d
-+$(OBJS): $(OBJ_DIR)/%.o : $(SRC_DIR)/%.cpp $(OBJ_DIR)/%.d | $(OBJ_DIR)
- 	$(CXX) $(LDFLAGS) $(CPPFLAGS) $(CXXFLAGS) -c $< -o $@
- 	@touch $@
- 
- 
--$(LIB_DIR)/libbdsg.a: $(OBJS)
-+$(LIB_DIR)/libbdsg.a: $(OBJS) | $(LIB_DIR)
- 	rm -f $@
- 	ar rs $@ $(OBJS)
- 
--$(BIN_DIR)/test_libbdsg: $(LIB_DIR)/libbdsg.a $(SRC_DIR)/test_libbdsg.cpp
-+$(BIN_DIR)/test_libbdsg: $(LIB_DIR)/libbdsg.a $(SRC_DIR)/test_libbdsg.cpp | $(BIN_DIR)
- 	mkdir -p $(BIN_DIR)
- 	$(CXX) $(LDFLAGS) $(CPPFLAGS) $(CXXFLAGS) -L $(LIB_DIR) $(SRC_DIR)/test_libbdsg.cpp -o $(BIN_DIR)/test_libbdsg $(LIB_FLAGS)
- 	chmod +x $(BIN_DIR)/test_libbdsg
--- 
-2.51.2
-
diff --git a/pkgs/by-name/vg/vg/0001-fix-dynamic-openmp-pthread.patch b/pkgs/by-name/vg/vg/0001-fix-dynamic-openmp-pthread.patch
new file mode 100644
index 000000000000..42409dd4cc51
--- /dev/null
+++ b/pkgs/by-name/vg/vg/0001-fix-dynamic-openmp-pthread.patch
@@ -0,0 +1,25 @@
+BUILD_STATIC restricts find_library to ".a", but glibc no longer ships
+libpthread.a, so FindOpenMP fails without OpenMP_pthread_LIBRARY and
+WFA2-lib then links the absent OpenMP::OpenMP_C target.
+---
+ CMakeLists.txt | 3 +++
+ 1 file changed, 3 insertions(+)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 28730a6..9577e5d 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -54,7 +54,10 @@ endif ()
+ # ---- Dependencies
+ 
+ if(OPENMP)
++  set(_saved_find_library_suffixes "${CMAKE_FIND_LIBRARY_SUFFIXES}")
++  set(CMAKE_FIND_LIBRARY_SUFFIXES "${_saved_find_library_suffixes}" ".so")
+   include(FindOpenMP)
++  set(CMAKE_FIND_LIBRARY_SUFFIXES "${_saved_find_library_suffixes}")
+ endif(OPENMP)
+ 
+ find_package(ZLIB)
+-- 
+2.54.0
+
diff --git a/pkgs/by-name/vg/vg/package.nix b/pkgs/by-name/vg/vg/package.nix
index 5cc0fb425efb..aa8f51cf6a7a 100644
--- a/pkgs/by-name/vg/vg/package.nix
+++ b/pkgs/by-name/vg/vg/package.nix
@@ -7,6 +7,7 @@
 
   # build-time
   autoconf,
+  ninja,
   automake,
   bison,
   cmake,
@@ -14,6 +15,7 @@
   gettext,
   hostname,
   libtool,
+  meson,
   perl,
   pkg-config,
   python3,
@@ -41,13 +43,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vg";
-  version = "1.75.1";
+  version = "1.77.0";
 
   src = fetchFromGitHub {
     owner = "vgteam";
     repo = "vg";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CPyOZ4w5b26NQ+bz5QSaB6DcwQnlyjNNHlK1hHIEu9s=";
+    hash = "sha256-PZ/SYj9Mtebwbav+Pu42eakSERHl2XQ/neQ6ftu2kGI=";
     fetchSubmodules = true;
   };
 
@@ -55,8 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace \
       Makefile \
         --replace-fail "/bin/bash" "${stdenv.shell}" \
-        --replace-fail "\$(shell arch)" "${stdenv.hostPlatform.uname.processor}" \
-        --replace-fail "vg_git_version.hpp]" "vg_git_version.hpp ]"
+        --replace-fail "\$(shell arch)" "${stdenv.hostPlatform.uname.processor}"
 
     substituteInPlace \
       deps/libbdsg/bdsg/deps/pybind11/tests/CMakeLists.txt \
@@ -66,19 +67,35 @@ stdenv.mkDerivation (finalAttrs: {
           "set(PYBIND11_FINDPYTHON ON)
           find_package(pybind11 "
 
+    # https://github.com/jemalloc/jemalloc/commit/1a15fe33a48c52bfe26ea83e49f0d317a47da3ea.patch
+    substituteInPlace deps/jemalloc/src/jemalloc_cpp.cpp \
+      --replace-fail \
+        'std::__throw_bad_alloc();' \
+        'throw std::bad_alloc();'
+
+    # gawk rejects the stray C comment (awk parses `/* */` as regex `* *`)
+    substituteInPlace deps/elfutils/config/known-dwarf.awk \
+      --replace-fail \
+        'set = "SECT"; /* */' \
+        'set = "SECT";'
+
+    patch -p1 -d deps/vcflib -i ${./0001-fix-dynamic-openmp-pthread.patch}
+
     patchShebangs ./
     patchShebangs deps/
 
-    patch -p1 -d deps/libbdsg -i ${./0001-Use-order-only-prerequisite-for-making-sure-dirs-exi.patch}
-
     pushd deps/htslib
       PACKAGE_VERSION=$(./version.sh)
       echo '#define HTSCODECS_VERSION_TEXT "$PACKAGE_VERSION"' > ./htscodecs/htscodecs/version.h
     popd
   '';
 
-  dontUseCmake = true; # cmake needed for deps, but not main package
   dontConfigure = true;
+  dontUseCmake = true; # needed for deps, but not main package
+  dontUseMesonConfigure = true;
+  dontUseNinjaBuild = true;
+  dontUseNinjaCheck = true;
+  dontUseNinjaInstall = true;
   enableParallelBuilding = true;
 
   __structuredAttrs = true;
@@ -94,8 +111,11 @@ stdenv.mkDerivation (finalAttrs: {
     gettext
     hostname
     libtool
+    meson
+    ninja
     perl
     pkg-config
+    protobuf
     which
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
@@ -155,7 +175,11 @@ stdenv.mkDerivation (finalAttrs: {
 
     mkdir -p $out/{bin,lib}
 
-    cp bin/* $out/bin/
+    # skip bin/unittest, a directory of test binaries
+    for f in bin/*; do
+      [[ -f "$f" ]] && cp "$f" $out/bin/
+    done
+
     cp -R lib/lib{handlegraph,vgio,hts,deflate}.so* $out/lib/
 
     runHook postInstall
