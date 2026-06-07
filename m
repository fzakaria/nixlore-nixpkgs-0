From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ponyc: 0.60.6 -> 0.64.0
Date: Sun, 07 Jun 2026 02:11:41 +0000
Message-ID: <529000.patch.2beaf021fad4@nixpkgs.nixlore.dev>
In-Reply-To: <529000@nixpkgs.nixlore.dev>
References: <529000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529000/commits/2beaf021fad4d10c73928de227e457dada107924
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need a patch to set PONY_LINKER to the same thing as $CC.

(cherry picked from commit d99a72f271feab96507821d3631e7f9ddb229c74)
---
 .../po/ponyc/disable-networking-tests.patch   | 25 +++++++--------
 pkgs/by-name/po/ponyc/fix-darwin-build.patch  |  6 ++--
 .../by-name/po/ponyc/genexe-pony-linker.patch | 26 +++++++++++++++
 pkgs/by-name/po/ponyc/package.nix             | 32 +++++++++++++------
 4 files changed, 63 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/by-name/po/ponyc/genexe-pony-linker.patch

diff --git a/pkgs/by-name/po/ponyc/disable-networking-tests.patch b/pkgs/by-name/po/ponyc/disable-networking-tests.patch
index a5f35792ec5a..2bf7d15a58b4 100644
--- a/pkgs/by-name/po/ponyc/disable-networking-tests.patch
+++ b/pkgs/by-name/po/ponyc/disable-networking-tests.patch
@@ -1,25 +1,23 @@
-From e49f97eb4b0fd27b26437638db7984fbcfd3a14f Mon Sep 17 00:00:00 2001
+From c1283b82daff94ebac21fc20cb8df0b05aa080f8 Mon Sep 17 00:00:00 2001
 From: Morgan Jones <me@numin.it>
-Date: Sun, 4 May 2025 15:46:07 -0700
-Subject: [PATCH] net: disable tests in the Nix sandbox
+Date: Fri, 22 May 2026 23:06:52 -0700
+Subject: [PATCH] net: disable networking tests
 
 ---
- packages/net/_test.pony | 19 +------------------
- 1 file changed, 1 insertion(+), 18 deletions(-)
+ packages/net/_test.pony | 18 ------------------
+ 1 file changed, 18 deletions(-)
 
 diff --git a/packages/net/_test.pony b/packages/net/_test.pony
-index 05462eb2..c0c6cdfa 100644
+index 1d7b2d6f..69cbeea6 100644
 --- a/packages/net/_test.pony
 +++ b/packages/net/_test.pony
-@@ -15,25 +15,8 @@ actor \nodoc\ Main is TestList
-   new make() => None
- 
-   fun tag tests(test: PonyTest) =>
--    // Tests below function across all systems and are listed alphabetically
-+    // (@numinit): only this test works in the Nix sandbox:
+@@ -20,24 +20,6 @@ actor \nodoc\ Main is TestList
+     // Tests below function across all systems and are listed alphabetically
+     test(_TestOsIpString)
      test(_TestTCPConnectionFailed)
 -    test(_TestTCPExpect)
 -    test(_TestTCPExpectOverBufferSize)
+-    test(_TestTCPExpectSetToZero)
 -    test(_TestTCPMute)
 -    test(_TestTCPProxy)
 -    test(_TestTCPUnmute)
@@ -39,4 +37,5 @@ index 05462eb2..c0c6cdfa 100644
  class \nodoc\ _TestPing is UDPNotify
    let _h: TestHelper
 -- 
-2.47.0
+2.53.0
+
diff --git a/pkgs/by-name/po/ponyc/fix-darwin-build.patch b/pkgs/by-name/po/ponyc/fix-darwin-build.patch
index 60446f73452e..47d99cfb9242 100644
--- a/pkgs/by-name/po/ponyc/fix-darwin-build.patch
+++ b/pkgs/by-name/po/ponyc/fix-darwin-build.patch
@@ -1,7 +1,7 @@
-diff --git a/src/libponyc/codegen/genexe.c b/src/libponyc/codegen/genexe.c
+diff --git a/src/libponyc/codegen/genexe.cc b/src/libponyc/codegen/genexe.cc
 index 3f0348eaa1..76b03030bf 100644
---- a/src/libponyc/codegen/genexe.c
-+++ b/src/libponyc/codegen/genexe.c
+--- a/src/libponyc/codegen/genexe.cc
++++ b/src/libponyc/codegen/genexe.cc
 @@ -308,7 +308,7 @@
    snprintf(ld_cmd, ld_len,
      "%s -execute -arch %.*s "
diff --git a/pkgs/by-name/po/ponyc/genexe-pony-linker.patch b/pkgs/by-name/po/ponyc/genexe-pony-linker.patch
new file mode 100644
index 000000000000..39fa7a117f19
--- /dev/null
+++ b/pkgs/by-name/po/ponyc/genexe-pony-linker.patch
@@ -0,0 +1,26 @@
+From ac4b2a65f997f7f779b9c63dbe683ba10a26fc7f Mon Sep 17 00:00:00 2001
+From: Morgan Jones <me@numin.it>
+Date: Fri, 22 May 2026 23:58:29 -0700
+Subject: [PATCH] genexe: take PONY_LINKER into account
+
+---
+ src/libponyc/codegen/genexe.cc | 3 +++
+ 1 file changed, 3 insertions(+)
+
+diff --git a/src/libponyc/codegen/genexe.cc b/src/libponyc/codegen/genexe.cc
+index 48f97578..5b9f36f1 100644
+--- a/src/libponyc/codegen/genexe.cc
++++ b/src/libponyc/codegen/genexe.cc
+@@ -1448,6 +1448,9 @@ static bool link_exe(compile_t* c, ast_t* program,
+ {
+   errors_t* errors = c->opt->check.errors;
+ 
++  if(c->opt->linker == NULL)
++    c->opt->linker = getenv("PONY_LINKER");
++
+   // Use embedded LLD for Linux, macOS, and Windows targets unless --linker
+   // escape hatch is specified. Sanitizer builds fall back to the system
+   // compiler driver for native compilation since sanitizer runtime libraries
+-- 
+2.53.0
+
diff --git a/pkgs/by-name/po/ponyc/package.nix b/pkgs/by-name/po/ponyc/package.nix
index 504a975c7ed1..3d01332e124f 100644
--- a/pkgs/by-name/po/ponyc/package.nix
+++ b/pkgs/by-name/po/ponyc/package.nix
@@ -13,6 +13,7 @@
   pcre2,
   pony-corral,
   python3,
+  zlib,
   # Not really used for anything real, just at build time.
   git,
   replaceVars,
@@ -22,31 +23,31 @@
   procps,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ponyc";
-  version = "0.60.6";
+  version = "0.64.0";
 
   src = fetchFromGitHub {
     owner = "ponylang";
     repo = "ponyc";
-    tag = version;
-    hash = "sha256-mBtSoFOX0dHtb0ojdT+uB1Lmu7Cak/3A8808dv3o1ik=";
+    tag = finalAttrs.version;
+    hash = "sha256-CdsfJO+7y7nvlDdCXdWRB4vmP9pB1Jz5CVwJuha+yds=";
     fetchSubmodules = true;
   };
 
-  benchmarkRev = "1.9.1";
+  benchmarkRev = "1.9.5";
   benchmark = fetchFromGitHub {
     owner = "google";
     repo = "benchmark";
-    rev = "v${benchmarkRev}";
-    hash = "sha256-5xDg1duixLoWIuy59WT0r5ZBAvTR6RPP7YrhBYkMxc8=";
+    rev = "v${finalAttrs.benchmarkRev}";
+    hash = "sha256-Mm4pG7zMB00iof32CxreoNBFnduPZTMp3reHMCIAFPQ=";
   };
 
   googletestRev = "1.17.0";
   googletest = fetchFromGitHub {
     owner = "google";
     repo = "googletest";
-    rev = "v${googletestRev}";
+    rev = "v${finalAttrs.googletestRev}";
     hash = "sha256-HIHMxAUR4bjmFLoltJeIAVSulVQ6kVuIT2Ku+lwAx/4=";
   };
 
@@ -64,12 +65,16 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libxml2
     z3
+    zlib
   ];
 
   patches = [
     # Sandbox disallows network access, so disabling problematic networking tests
     ./disable-networking-tests.patch
     ./disable-process-tests.patch
+
+    # Take PONY_LINKER into account
+    ./genexe-pony-linker.patch
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     (replaceVars ./fix-darwin-build.patch {
@@ -116,6 +121,12 @@ stdenv.mkDerivation rec {
   preBuild = ''
     extraFlags=(build_flags=-j$NIX_BUILD_CORES)
   ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    export PONY_LINKER="$CC"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    export PONY_LINKER=ld
+  ''
   + lib.optionalString stdenv.hostPlatform.isAarch64 ''
     # See this relnote about building on Raspbian:
     # https://github.com/ponylang/ponyc/blob/0.46.0/.release-notes/0.45.2.md
@@ -129,7 +140,7 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   makeFlags = [
-    "PONYC_VERSION=${version}"
+    "PONYC_VERSION=${finalAttrs.version}"
     "prefix=${placeholder "out"}"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin ([ "bits=64" ] ++ lib.optional (!lto) "lto=no");
@@ -159,6 +170,7 @@ stdenv.mkDerivation rec {
     wrapProgram $out/bin/ponyc \
       --prefix PATH ":" "${stdenv.cc}/bin" \
       --set-default CC "$CC" \
+      --set-default PONY_LINKER "$PONY_LINKER" \
       --prefix PONYPATH : "${
         lib.makeLibraryPath [
           pcre2
@@ -192,4 +204,4 @@ stdenv.mkDerivation rec {
       "aarch64-darwin"
     ];
   };
-}
+})
