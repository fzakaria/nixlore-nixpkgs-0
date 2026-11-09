From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/4]_mirth:_0-unstable-2026-10-28_=E2=86=92_0-unstable-2?= =?utf-8?q?026-11-20?=
Date: Mon, 09 Nov 2026 07:48:37 +0000
Message-ID: <585303.patch.0a4701312972@nixpkgs.nixlore.dev>
In-Reply-To: <585303@nixpkgs.nixlore.dev>
References: <585303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585303/commits/0a4701312972fc21593c1df3230aec454636f210
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mirth/package.nix | 33 +++++++++++--------------------
 1 file changed, 12 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/mi/mirth/package.nix b/pkgs/by-name/mi/mirth/package.nix
index 6fb42ca1e7cf..f654e4249fb6 100644
--- a/pkgs/by-name/mi/mirth/package.nix
+++ b/pkgs/by-name/mi/mirth/package.nix
@@ -8,8 +8,8 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mirth";
-  version = "0-unstable-2026-10-28";
-  gitRev = "966c78fd600ac9b87184c12aec5551ba31233b86";
+  version = "0-unstable-2026-11-20";
+  gitRev = "3f0d776de0edec4737ba144ed35f7f3c6a6f5383";
   __structuredAttrs = true;
 
   src = fetchzip {
@@ -18,30 +18,22 @@ stdenv.mkDerivation (finalAttrs: {
       "https://github.com/mirth-lang/mirth/archive/${finalAttrs.gitRev}.zip"
       "https://git.sr.ht/~typeswitch/mirth/archive/${finalAttrs.gitRev}.tar.gz"
     ];
-    hash = "sha256-ir/dscN1eQmCFyEU8MMUUGgxsa6NGl8pcQ4sQKAAUQo=";
+    hash = "sha256-/zUNDjZn9d0qGJNmIDCLGJrMojD223xfa6o27iJJUck=";
   };
 
-  postPatch =
-    # Bug report: https://codeberg.org/typeswitch/mirth/issues/1
-    lib.optionalString (with stdenv.buildPlatform; isAarch64 && isLinux) ''
-      substituteInPlace bin/mirth0.c \
-        --replace-fail "WRAP_I63(24LL);" "WRAP_I63(16LL);"
-      substituteInPlace lib/std/world.mth \
-        --replace-fail "Linux -> 24u," "Linux -> running-arch Arch.ARM64 = if(16u, 24u),"
-    ''
+  postPatch = ''
     # Replace hard-coded GCC with stdenv’s C compiler.
     # NOTE: newer GCC requires optimization level ≥1 to use fortity. -O1 is
     # fast enough as a default for the compiler stages.
-    + ''
-      substituteInPlace Makefile \
-        --replace-fail "-O0" "-O1" \
-        --replace-fail "CC=gcc \$(C99FLAGS)" "CC=${buildPackages.stdenv.cc.targetPrefix}cc \$(C99FLAGS)"
-    ''
+    # noted: https://codeberg.org/typeswitch/mirth/issues/1
+    substituteInPlace Makefile \
+      --replace-fail "-O0" "-O1" \
+      --replace-fail "CC=gcc \$(C99FLAGS)" "CC=${buildPackages.stdenv.cc.targetPrefix}cc \$(C99FLAGS)"
+
     # Override the final binary, mirth3, with the target’s C compiler & -O2
     # optimization for distribution.
-    + ''
-      echo "bin/mirth3: CC := ${stdenv.cc.targetPrefix}cc \$(C99FLAGS) -O2" >>Makefile
-    '';
+    echo "bin/mirth3: CC := ${stdenv.cc.targetPrefix}cc \$(C99FLAGS) -O2" >>Makefile
+  '';
 
   outputs = [
     "out"
@@ -62,8 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     "bin/mirth3"
   ];
 
-  # st_mode substitution intentionally diverges from the pre-generated mirth0.c
-  doCheck = with stdenv.buildPlatform; !(isAarch64 && isLinux);
+  doCheck = true;
 
   installPhase = ''
     runHook preInstall
