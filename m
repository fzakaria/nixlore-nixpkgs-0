From: "Sophie D" <commits@scd31.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustPlatform.bindgenHook: use build platform headers for build-platform crates
Date: Mon, 05 Oct 2026 10:03:53 +0000
Message-ID: <570455.patch.8309396ad0a5@nixpkgs.nixlore.dev>
In-Reply-To: <570455@nixpkgs.nixlore.dev>
References: <570455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570455/commits/8309396ad0a54d6654186bb137c834a1d59b6ded
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/hooks/default.nix     | 43 ++++++++++++++-----
 .../hooks/rust-bindgen-hook-build-platform.sh | 11 +++++
 2 files changed, 43 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/build-support/rust/hooks/rust-bindgen-hook-build-platform.sh

diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
index d17c6c0b4a12..685e1cdaebaf 100644
--- a/pkgs/build-support/rust/hooks/default.nix
+++ b/pkgs/build-support/rust/hooks/default.nix
@@ -1,6 +1,8 @@
 {
+  buildPackages,
   cargo-nextest,
   clang,
+  concatText,
   diffutils,
   lib,
   makeSetupHook,
@@ -127,15 +129,34 @@
     meta.license = lib.licenses.mit;
   } ./maturin-build-hook.sh;
 
-  bindgenHook = makeSetupHook {
-    name = "rust-bindgen-hook";
-    substitutions = {
-      libclang = (lib.getLib clang.cc);
-      inherit clang;
-      targetFlag = lib.optionalString (
-        !lib.systems.equals stdenv.targetPlatform stdenv.hostPlatform
-      ) "--target=${stdenv.targetPlatform.config}";
-    };
-    meta.license = lib.licenses.mit;
-  } ./rust-bindgen-hook.sh;
+  bindgenHook =
+    let
+      isCross = !lib.systems.equals stdenv.targetPlatform stdenv.hostPlatform;
+      hostRustTarget = stdenv.hostPlatform.rust.rustcTarget;
+      targetRustTarget = stdenv.targetPlatform.rust.rustcTarget;
+      isSplitBuildPlatform = isCross && hostRustTarget != targetRustTarget;
+    in
+    makeSetupHook
+      {
+        name = "rust-bindgen-hook";
+        substitutions = {
+          libclang = (lib.getLib clang.cc);
+          inherit clang;
+          targetFlag = lib.optionalString isCross "--target=${stdenv.targetPlatform.config}";
+        }
+        // lib.optionalAttrs isSplitBuildPlatform {
+          buildClang = buildPackages.clang;
+          buildRustTarget = lib.replaceStrings [ "-" ] [ "_" ] hostRustTarget;
+        };
+        meta.license = lib.licenses.mit;
+      }
+      (
+        if isSplitBuildPlatform then
+          concatText "rust-bindgen-hook.sh" [
+            ./rust-bindgen-hook.sh
+            ./rust-bindgen-hook-build-platform.sh
+          ]
+        else
+          ./rust-bindgen-hook.sh
+      );
 }
diff --git a/pkgs/build-support/rust/hooks/rust-bindgen-hook-build-platform.sh b/pkgs/build-support/rust/hooks/rust-bindgen-hook-build-platform.sh
new file mode 100644
index 000000000000..301caf9bd1e7
--- /dev/null
+++ b/pkgs/build-support/rust/hooks/rust-bindgen-hook-build-platform.sh
@@ -0,0 +1,11 @@
+# When cross compiling, build scripts also compile crates for the build
+# platform, which need the build platform's headers instead. bindgen prefers
+# BINDGEN_EXTRA_CLANG_ARGS_<target> over the generic
+# variable above, which then only serves the host platform.
+
+populateBindgenBuildPlatformEnv () {
+    BINDGEN_EXTRA_CLANG_ARGS_@buildRustTarget@="$(< @buildClang@/nix-support/cc-cflags) $(< @buildClang@/nix-support/libc-cflags) $(< @buildClang@/nix-support/libcxx-cxxflags) ${NIX_CFLAGS_COMPILE_FOR_BUILD-}"
+    export BINDGEN_EXTRA_CLANG_ARGS_@buildRustTarget@
+}
+
+postHook="${postHook:-}"$'\n'"populateBindgenBuildPlatformEnv"$'\n'
