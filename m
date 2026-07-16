From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] p4c: fix build
Date: Thu, 16 Jul 2026 15:08:38 +0000
Message-ID: <542616.patch.e40243fbd2f0@nixpkgs.nixlore.dev>
In-Reply-To: <542616@nixpkgs.nixlore.dev>
References: <542616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542616/commits/e40243fbd2f0a040ee753a8a90ecd3ae6529953f
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the cstdint header required by GCC 15 and wrap the driver with its Python and C compiler runtime dependencies.

Configure Fontconfig for Graphviz and provide a writable cache while Doxygen generates documentation.

Suggested-by: Shreyas Pals <71091209+Shreyas-Pals@users.noreply.github.com>
Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
---
 pkgs/development/compilers/p4c/default.nix  | 21 +++++++++++++++++++++
 pkgs/development/compilers/p4c/gcc-15.patch | 12 ++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/compilers/p4c/gcc-15.patch

diff --git a/pkgs/development/compilers/p4c/default.nix b/pkgs/development/compilers/p4c/default.nix
index 2bb196df1263..93265114e913 100644
--- a/pkgs/development/compilers/p4c/default.nix
+++ b/pkgs/development/compilers/p4c/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   fetchpatch,
   cmake,
+  makeWrapper,
   boehmgc,
   bison,
   flex,
@@ -13,6 +14,8 @@
   python3,
   doxygen,
   graphviz,
+  makeFontsConf,
+  writableTmpDirAsHomeHook,
   libbpf,
   libllvm,
   enableDocumentation ? true,
@@ -47,6 +50,8 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/p4lang/p4c/commit/6756816100b7c51e3bf717ec55114a8e8575ba1d.patch";
       hash = "sha256-wWM1qjgQCNMPdrhQF38jzFgODUsAcaHTajdbV7L3y8o=";
     })
+    # Fix gcc-15 build by including cstdint directly.
+    ./gcc-15.patch
   ];
 
   postFetch = ''
@@ -54,6 +59,10 @@ stdenv.mkDerivation (finalAttrs: {
     rm -rf control-plane/p4runtime
   '';
 
+  env = lib.optionalAttrs enableDocumentation {
+    FONTCONFIG_FILE = makeFontsConf { fontDirectories = [ ]; };
+  };
+
   cmakeFlags = [
     "-DENABLE_BMV2=${toCMakeBoolean enableBMV2}"
     "-DENABLE_EBPF=${toCMakeBoolean enableBPF}"
@@ -77,12 +86,14 @@ stdenv.mkDerivation (finalAttrs: {
     bison
     flex
     cmake
+    makeWrapper
     protobuf
     python3
   ]
   ++ lib.optionals enableDocumentation [
     doxygen
     graphviz
+    writableTmpDirAsHomeHook
   ]
   ++ lib.optionals enableBPF [
     libllvm
@@ -97,6 +108,16 @@ stdenv.mkDerivation (finalAttrs: {
     flex
   ];
 
+  postInstall = ''
+    wrapProgram $out/bin/p4c \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          python3
+          stdenv.cc
+        ]
+      }
+  '';
+
   meta = {
     changelog = "https://github.com/p4lang/p4c/releases";
     description = "Reference compiler for the P4 programming language";
diff --git a/pkgs/development/compilers/p4c/gcc-15.patch b/pkgs/development/compilers/p4c/gcc-15.patch
new file mode 100644
index 000000000000..b6ae7d4764a3
--- /dev/null
+++ b/pkgs/development/compilers/p4c/gcc-15.patch
@@ -0,0 +1,12 @@
+diff --git a/lib/log.cpp b/lib/log.cpp
+index c85962822..7b1bc1ae7 100644
+--- a/lib/log.cpp
++++ b/lib/log.cpp
+@@ -22,6 +22,7 @@ limitations under the License.
+ #define NOGC_ARGS
+ #endif /* HAVE_LIBGC */
+ 
++#include <cstdint>
+ #include <cstring>
+ #include <fstream>  // IWYU pragma: keep
+ #include <iomanip>
