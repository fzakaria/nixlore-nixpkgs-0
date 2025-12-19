From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsCross.x86_64-freebsd.pkgsStatic.ghc: fix build
Date: Fri, 19 Dec 2025 11:51:39 +0000
Message-ID: <472361.patch.8797be3f9e9d@nixpkgs.nixlore.dev>
In-Reply-To: <472361@nixpkgs.nixlore.dev>
References: <472361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472361/commits/8797be3f9e9db0db2cb2d4f3f34d84cffdc6975d
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghc/common-hadrian.nix      | 10 ++++++++++
 .../compilers/llvm/common/compiler-rt/default.nix      | 10 +++++++---
 2 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index e32880fb02b7..cac579d7d67a 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -606,6 +606,16 @@ stdenv.mkDerivation (
         "-j$NIX_BUILD_CORES"
         ${lib.escapeShellArgs hadrianSettings}
       )
+    ''
+    # Configure tests the C compiler by building and linking. This works mostly fine,
+    # even in pkgsStatic, even though the makeStatic adapater doesn't actually take
+    # effect for the target platform here. This only works, because stdenv provides
+    # some core libraries as shared objects in pkgsStatic as well.
+    # FreeBSD has disabled this entirely, and thus configure would fail this step.
+    # Only provide -static for non-darwin, because on darwin we only build mostly-static
+    # binaries anyway, which don't use -static.
+    + lib.optionalString (targetPlatform.isStatic && !targetPlatform.isDarwin) ''
+      export NIX_CFLAGS_LINK_FOR_TARGET+=" -static"
     '';
 
     ${if targetPlatform.isGhcjs then "configureScript" else null} = "emconfigure ./configure";
diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
index a81e79aad26c..bcb1cec0fc61 100644
--- a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
@@ -94,9 +94,13 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ jq ];
-  buildInputs =
-    lib.optional (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isRiscV) linuxHeaders
-    ++ lib.optional (stdenv.hostPlatform.isFreeBSD) freebsd.include;
+  buildInputs = lib.optional (
+    stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isRiscV
+  ) linuxHeaders;
+
+  # Not adding this to buildInputs to avoid propagation when isStatic. Propagation would break
+  # the correct order of header lookup paths in NIX_CFLAGS_COMPILE for libcxx.
+  depsHostHost = lib.optional (stdenv.hostPlatform.isFreeBSD) freebsd.include;
 
   env = {
     NIX_CFLAGS_COMPILE = toString (
