From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] cygwin-dll-path: init hook
Date: Tue, 30 Sep 2025 16:24:33 +0000
Message-ID: <447520.patch.1269b735ac52@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/1269b735ac525f078d1fd9f7e36795561dd2bbcf
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/default.nix     | 19 ++++++++++++-------
 .../setup-hooks/cygwin-dll-path.sh            | 10 ++++++++++
 pkgs/stdenv/generic/make-derivation.nix       |  1 +
 3 files changed, 23 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/build-support/setup-hooks/cygwin-dll-path.sh

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 89cc7c4ce4fd..b3c009595562 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -602,13 +602,18 @@ stdenvNoCC.mkDerivation {
       dontUnpack = true;
       installPhase =
         if targetPlatform.isCygwin then
-          ''
-            echo addToSearchPath "HOST_PATH" "${cc_solib}/bin" >> $out
-            # Work around build failure caused by the gnulib workaround for
-            # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=114870. remove after
-            # gnulib is updated in core packages (e.g. iconv, gnupatch, gnugrep)
-            echo appendToVar configureFlags gl_cv_clean_version_stddef=yes >> $out
-          ''
+          (
+            ''
+              echo addToSearchPath "_HOST_PATH" "${cc_solib}/bin" >> $out
+              # Work around build failure caused by the gnulib workaround for
+              # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=114870. remove after
+              # gnulib is updated in core packages (e.g. iconv, gnupatch, gnugrep)
+              echo appendToVar configureFlags gl_cv_clean_version_stddef=yes >> $out
+            ''
+            + lib.optionalString (hostPlatform.canExecute targetPlatform) ''
+              echo addToSearchPath "_PATH" "${cc_solib}/bin" >> $out
+            ''
+          )
         else
           ''
             echo addToSearchPath "LINK_DLL_FOLDERS" "${cc_solib}/lib" > $out
diff --git a/pkgs/build-support/setup-hooks/cygwin-dll-path.sh b/pkgs/build-support/setup-hooks/cygwin-dll-path.sh
new file mode 100644
index 000000000000..27994475aa91
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/cygwin-dll-path.sh
@@ -0,0 +1,10 @@
+# shellcheck shell=bash
+
+_addDLLPaths() {
+  # this reverts part of what strictDeps does, but this is needed for DLLs to be
+  # found before cygwin-dll-link runs
+  addToSearchPath "_PATH" "$1/bin"
+}
+
+# shellcheck disable=SC2154
+addEnvHooks "$targetOffset" _addDLLPaths
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 0a46f9b11c53..75b3e674f6f9 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -476,6 +476,7 @@ let
           ++ optional separateDebugInfo' ../../build-support/setup-hooks/separate-debug-info.sh
           ++ optional isWindows ../../build-support/setup-hooks/win-dll-link.sh
           ++ optional isCygwin ../../build-support/setup-hooks/cygwin-dll-link.sh
+          ++ optional (isCygwin && canExecuteHostOnBuild) ../../build-support/setup-hooks/cygwin-dll-path.sh
           ++ optionals doCheck nativeCheckInputs
           ++ optionals doInstallCheck nativeInstallCheckInputs;
 
