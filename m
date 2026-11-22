From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/16] lean4: 4.35.0 -> 4.36.0
Date: Sun, 22 Nov 2026 17:56:15 +0000
Message-ID: <591796.patch.af107393a992@nixpkgs.nixlore.dev>
In-Reply-To: <591796@nixpkgs.nixlore.dev>
References: <591796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591796/commits/af107393a9929edde6995e46a2aebe0471ea778a
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libcadical.a is now statically linked into libleanshared.so. Upstream
builds libcadical.a with -fvisibility=hidden to avoid re-exporting its
symbols.

We can achieve the same result with suitable linker flags.

For this release, it seems that we are forced to build up to stage2 to
get around an issue with the checked-in stage0 (it does not include this
revert: https://github.com/leanprover/lean4/pull/15655).

Also, make the cadical' buildInput overridable.
---
 .../le/lean4/cadical-no-reexport.patch        | 23 ++++++++++++++++
 pkgs/by-name/le/lean4/package.nix             | 26 ++++++++++---------
 2 files changed, 37 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/by-name/le/lean4/cadical-no-reexport.patch

diff --git a/pkgs/by-name/le/lean4/cadical-no-reexport.patch b/pkgs/by-name/le/lean4/cadical-no-reexport.patch
new file mode 100644
index 000000000000..46df82ec4c69
--- /dev/null
+++ b/pkgs/by-name/le/lean4/cadical-no-reexport.patch
@@ -0,0 +1,23 @@
+diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
+index 221d91210f..be1f047e31 100644
+--- a/src/CMakeLists.txt
++++ b/src/CMakeLists.txt
+@@ -531,8 +531,16 @@ if(CMAKE_SYSTEM_NAME MATCHES "Darwin")
+ endif()
+ 
+ if(CADICAL_LIB)
+-  string(APPEND TOOLCHAIN_STATIC_LINKER_FLAGS " -lcadical")
+-  string(APPEND TOOLCHAIN_SHARED_LINKER_FLAGS " -lcadical")
++  if(CMAKE_SYSTEM_NAME MATCHES "Linux")
++    string(APPEND TOOLCHAIN_STATIC_LINKER_FLAGS " -lcadical")
++    string(APPEND TOOLCHAIN_SHARED_LINKER_FLAGS " -lcadical -Wl,--exclude-libs,libcadical.a")
++  elseif(CMAKE_SYSTEM_NAME MATCHES "Darwin")
++    string(APPEND TOOLCHAIN_STATIC_LINKER_FLAGS " -lcadical")
++    string(APPEND TOOLCHAIN_SHARED_LINKER_FLAGS " -Wl,-hidden-lcadical")
++  else()
++    string(APPEND TOOLCHAIN_STATIC_LINKER_FLAGS " -lcadical")
++    string(APPEND TOOLCHAIN_SHARED_LINKER_FLAGS " -lcadical")
++  endif()
+ endif()
+ 
+ string(APPEND TOOLCHAIN_STATIC_LINKER_FLAGS " ${LEAN_CXX_STDLIB}")
diff --git a/pkgs/by-name/le/lean4/package.nix b/pkgs/by-name/le/lean4/package.nix
index ca1ec5ff9e4c..8f5f1bdca9fc 100644
--- a/pkgs/by-name/le/lean4/package.nix
+++ b/pkgs/by-name/le/lean4/package.nix
@@ -9,6 +9,7 @@
   which,
   gmp,
   cadical,
+  cadical' ? cadical.override { version = "2.1.3"; },
   leangz,
   makeWrapper,
   openssl,
@@ -17,6 +18,7 @@
   enableMimalloc ? true,
   ctestCheckHook,
   coreutils,
+  curl,
   perl,
   python3,
   tzdata,
@@ -25,13 +27,9 @@
 
   # Official releases go up to `stage2`.  It should typically be enough to build `stage1`, but
   # obscure issues can arise if the checked-in `stage0` is not up-to-date.
-  leanStage ? 1,
+  leanStage ? 2,
 }:
 
-let
-  cadical' = cadical.override { version = "2.1.3"; };
-in
-
 assert lib.elem leanStage [
   1
   2
@@ -40,7 +38,7 @@ assert lib.elem leanStage [
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lean4";
-  version = "4.35.0";
+  version = "4.36.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -49,15 +47,19 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "leanprover";
     repo = "lean4";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WjyIRo2BvfnNq13r+YSnTc6VaYupKJIsgfQhFBMa0aU=";
+    hash = "sha256-9SOI50OuqCknfsJGGpIyzaDRDGADqsJza+5iWbeFmzc=";
   };
 
   patches = [
     # Darwin's stdenv uses GNU sed and the GNU coreutils
     ./macos-test-flags-gnu.patch
+
+    # Don't export `libcadical.a`'s symbols in Lean's shared libraries
+    ./cadical-no-reexport.patch
   ];
 
   postPatch = ''
+    chmod +x tests/lake/tests/samply/mock-samply.py
     patchShebangs --build stage0/src/bin/ src/bin/ tests/
 
     substituteInPlace src/lean.mk.in \
@@ -86,16 +88,12 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    cadical'
     gmp
     libuv
     openssl
   ];
 
-  postInstall = ''
-    wrapProgram $out/bin/lean \
-      --prefix PATH : ${cadical'}/bin
-  '';
-
   # Using a vendored version rather than nixpkgs' version to match the exact version required by
   # Lean.  Apparently, even a slight version change can impact greatly the final performance.
   mimalloc-src = fetchFromGitHub {
@@ -113,6 +111,9 @@ stdenv.mkDerivation (finalAttrs: {
   # Intentionally untyped i.e. no `-DFOO:BOOL=FALSE`. The top-level CMakeLists.txt will not forward
   # the flags to each stage otherwise.
   cmakeFlags = [
+    "-DCADICAL_INCLUDE_DIR=${lib.getDev cadical'}/include"
+    "-DCADICAL_LIB=${lib.getLib cadical'}/lib/libcadical.a"
+
     "-DFETCHCONTENT_FULLY_DISCONNECTED=ON"
     "-DUSE_MIMALLOC=${if enableMimalloc then "ON" else "OFF"}"
 
@@ -141,6 +142,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeCheckInputs = [
     ctestCheckHook
+    curl # Needed by tests/lake/tests/samply/test.sh
     perl
     python3
     tzdata
