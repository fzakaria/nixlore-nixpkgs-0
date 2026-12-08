From: "ArcOnyx" <11323309+arconyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lix: add clang for build machine to fix cross builds
Date: Tue, 08 Dec 2026 14:09:36 +0000
Message-ID: <599305.patch.7ea6a09e7e74@nixpkgs.nixlore.dev>
In-Reply-To: <599305@nixpkgs.nixlore.dev>
References: <599305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599305/commits/7ea6a09e7e747a23aae4dd895da44c00920ac047
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes cross-compilation failing due to meson being unable to detect
compilers for the build machine.

Fixes #598256

(cherry picked from commit 105edc46e6f0787c3215dc6d6d09c26ff2aa5b6d)
---
 .../tools/package-management/lix/common-lix.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/package-management/lix/common-lix.nix b/pkgs/tools/package-management/lix/common-lix.nix
index 084a511858a9..0162d1b59495 100644
--- a/pkgs/tools/package-management/lix/common-lix.nix
+++ b/pkgs/tools/package-management/lix/common-lix.nix
@@ -188,12 +188,14 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   strictDeps = true;
-  disallowedReferences = lib.optionals isLLVMOnly [
-    # We don't want the Clang.
-    stdenv.cc.cc
-    # We don't want the underlying GCC neither!
-    stdenv.cc.cc.stdenv.cc.cc
-  ];
+  disallowedReferences =
+    lib.optionals isLLVMOnly [
+      # We don't want the Clang.
+      stdenv.cc.cc
+      # We don't want the underlying GCC neither!
+      stdenv.cc.cc.stdenv.cc.cc
+    ]
+    ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) buildPackages.clangStdenv.cc;
   __structuredAttrs = true;
 
   # dep closure for builtin builders in meson array form for immediate use
@@ -290,7 +292,8 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals (withPlugins && finalAttrs.doInstallCheck) [
     curl
   ]
-  ++ lib.optionals useLicxxbridge [ licxxbridge ];
+  ++ lib.optionals useLicxxbridge [ licxxbridge ]
+  ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) buildPackages.clangStdenv.cc;
 
   buildInputs = [
     boost
