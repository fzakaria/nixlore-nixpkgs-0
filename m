From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rustPlatform.bindgenHook: Reuse targetFlags from rust-bindgen
Date: Fri, 23 Oct 2026 20:57:43 +0000
Message-ID: <578047.patch.63ee48d8fb31@nixpkgs.nixlore.dev>
In-Reply-To: <578047@nixpkgs.nixlore.dev>
References: <578047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578047/commits/63ee48d8fb3177f4ca501a39077b3006b418529a
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need to have this logic duplicated in two places.
---
 pkgs/build-support/rust/hooks/default.nix          | 5 ++---
 pkgs/build-support/rust/hooks/rust-bindgen-hook.sh | 2 +-
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
index d17c6c0b4a12..45dda1fd0dce 100644
--- a/pkgs/build-support/rust/hooks/default.nix
+++ b/pkgs/build-support/rust/hooks/default.nix
@@ -5,6 +5,7 @@
   lib,
   makeSetupHook,
   rust,
+  rust-bindgen,
   stdenv,
   pkgsHostTarget,
   pkgsTargetTarget,
@@ -132,9 +133,7 @@
     substitutions = {
       libclang = (lib.getLib clang.cc);
       inherit clang;
-      targetFlag = lib.optionalString (
-        !lib.systems.equals stdenv.targetPlatform stdenv.hostPlatform
-      ) "--target=${stdenv.targetPlatform.config}";
+      inherit (rust-bindgen.passthru) targetFlags;
     };
     meta.license = lib.licenses.mit;
   } ./rust-bindgen-hook.sh;
diff --git a/pkgs/build-support/rust/hooks/rust-bindgen-hook.sh b/pkgs/build-support/rust/hooks/rust-bindgen-hook.sh
index ba39686d3a1b..1b0c5d749b66 100644
--- a/pkgs/build-support/rust/hooks/rust-bindgen-hook.sh
+++ b/pkgs/build-support/rust/hooks/rust-bindgen-hook.sh
@@ -6,7 +6,7 @@
 
 populateBindgenEnv () {
     export LIBCLANG_PATH=@libclang@/lib
-    BINDGEN_EXTRA_CLANG_ARGS="@targetFlag@ $(< @clang@/nix-support/cc-cflags) $(< @clang@/nix-support/libc-cflags) $(< @clang@/nix-support/libcxx-cxxflags) $NIX_CFLAGS_COMPILE"
+    BINDGEN_EXTRA_CLANG_ARGS="@targetFlags@ $(< @clang@/nix-support/cc-cflags) $(< @clang@/nix-support/libc-cflags) $(< @clang@/nix-support/libcxx-cxxflags) $NIX_CFLAGS_COMPILE"
     export BINDGEN_EXTRA_CLANG_ARGS
 }
 
