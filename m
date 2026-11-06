From: "Sean Whitton" <spwhitton@spwhitton.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacs: Stop patching comp.el with libgccjit paths on Linux
Date: Fri, 06 Nov 2026 17:34:56 +0000
Message-ID: <584104.patch.a9c3e0391ee6@nixpkgs.nixlore.dev>
In-Reply-To: <584104@nixpkgs.nixlore.dev>
References: <584104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584104/commits/a9c3e0391ee68d161f9902211429dedbe32e8d32
X-GitHub-Login: spwhitton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libgccjit's embedded driver now knows where binutils and libc are , so the -B
options we were baking into the default value of native-comp-driver-options
and LIBRARY_PATH are redundant.  Keep both for Darwin, which the libgccjit
change does not cover.

Besides the simplification, this fixes a user-visible problem: a user who sets
native-comp-driver-options in their init file no longer breaks native
compilation.

Assisted-by: Anthropic Claude Opus 5.5
---
 pkgs/applications/editors/emacs/build-support/wrapper.nix | 4 +++-
 pkgs/applications/editors/emacs/make-emacs.nix            | 7 ++++++-
 pkgs/development/compilers/gcc/common/configure-flags.nix | 3 +--
 3 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.nix b/pkgs/applications/editors/emacs/build-support/wrapper.nix
index f3031425b3eb..464d8d42493f 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper.nix
+++ b/pkgs/applications/editors/emacs/build-support/wrapper.nix
@@ -57,7 +57,9 @@ let
         {
           inherit explicitRequires lndir emacs;
         }
-        // lib.optionalAttrs withNativeCompilation {
+        # Only set where Emacs itself still sets it, which is only on Darwin
+        # (see make-emacs.nix).
+        // lib.optionalAttrs (emacs ? LIBRARY_PATH) {
           inherit (emacs) LIBRARY_PATH;
         }
       )
diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index 435e2750b213..060dcb0937ee 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -165,7 +165,10 @@ stdenv.mkDerivation (finalAttrs: {
     ++ [
       ./load-the-early-default-library-after-early-init.el.patch
     ]
-    ++ lib.optionals withNativeCompilation [
+    # On non-Darwin, libgccjit's embedded driver already knows where binutils
+    # and libc are (see jitDriverFlags in
+    # pkgs/development/compilers/gcc/common/configure-flags.nix).
+    ++ lib.optionals (withNativeCompilation && stdenv.hostPlatform.isDarwin) [
       (replaceVars ./native-comp-driver-options-30.patch {
         backendPath = (
           lib.concatStringsSep " " (
@@ -416,6 +419,8 @@ stdenv.mkDerivation (finalAttrs: {
   env =
     lib.optionalAttrs withNativeCompilation {
       NATIVE_FULL_AOT = "1";
+    }
+    // lib.optionalAttrs (withNativeCompilation && stdenv.hostPlatform.isDarwin) {
       LIBRARY_PATH = lib.concatStringsSep ":" libGccJitLibraryPaths;
     }
     // lib.optionalAttrs (variant == "macport") {
diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
index e9aa8c4a95f7..7c7479a20e78 100644
--- a/pkgs/development/compilers/gcc/common/configure-flags.nix
+++ b/pkgs/development/compilers/gcc/common/configure-flags.nix
@@ -133,8 +133,7 @@ let
   # bintools-wrapper does for ld.  Invoking libgccjit doesn't mean starting an
   # executable so we can't do it with a shell script.  Without this, every
   # user of libgccjit would just have to pass in identical -B options
-  # themselves through gcc_jit_context_add_driver_option (cf. the
-  # native-comp-driver-options patch in pkgs/applications/editors/emacs).
+  # themselves through gcc_jit_context_add_driver_option.
   #
   # The driver also fails to find this derivation's own directories.
   # It locates its installation by relocating the configured prefix relative
