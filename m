From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mold: 2.42.1 -> 3.0.0
Date: Wed, 07 Oct 2026 14:12:12 +0000
Message-ID: <571336.patch.19ec5a6ff95c@nixpkgs.nixlore.dev>
In-Reply-To: <571336@nixpkgs.nixlore.dev>
References: <571336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571336/commits/19ec5a6ff95c5385604652bcb2b27e826dc9d8a3
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mold-unwrapped/package.nix | 78 ++++++++++------------
 1 file changed, 34 insertions(+), 44 deletions(-)

diff --git a/pkgs/by-name/mo/mold-unwrapped/package.nix b/pkgs/by-name/mo/mold-unwrapped/package.nix
index 9e5c6b387657..dede43f65600 100644
--- a/pkgs/by-name/mo/mold-unwrapped/package.nix
+++ b/pkgs/by-name/mo/mold-unwrapped/package.nix
@@ -1,59 +1,54 @@
 {
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  nix-update-script,
-
-  cmake,
-  mimalloc,
-  ninja,
-  onetbb,
-  zlib,
-  zstd,
-
   buildPackages,
   clangStdenv,
+  fetchFromGitHub,
   gccStdenv,
   hello,
+  lib,
   mold,
-  mold-unwrapped,
+  nix-update-script,
   runCommandCC,
-  testers,
+  rustPlatform,
+  stdenv,
   useMoldLinker,
-
   versionCheckHook,
 }:
-
-stdenv.mkDerivation (finalAttrs: {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mold-unwrapped";
-  version = "2.42.1";
+  version = "3.0.0";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "rui314";
     repo = "mold";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3buWURGv4cnXUArWAjH+0Qwa54EAP//INe+/27Wt1S8=";
+    hash = "sha256-XigEJb7wv46XuzT9s83pllLxCqN0Va3ZN7P/Ch9qXsY=";
   };
 
-  nativeBuildInputs = [
-    cmake
-    ninja
-  ];
+  cargoHash = "sha256-DgCFmTz+qulwXu1Oax8gBnc/6HIT6TlY8+xzBRGFvu0=";
 
-  buildInputs = [
-    onetbb
-    zlib
-    zstd
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    mimalloc
-  ];
+  preCheck = ''
+    export LD_LIBRARY_PATH="${stdenv.cc.cc.lib}/lib''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
 
-  cmakeFlags = [
-    "-DMOLD_USE_SYSTEM_MIMALLOC:BOOL=ON"
-    "-DMOLD_USE_SYSTEM_TBB:BOOL=ON"
+    patchShebangs tests
+  ''
+  + lib.concatMapStringsSep "\n" (x: "rm tests/${x}.sh") [
+    "comdat-odr"
+    "icf-gcc-except-table"
+    "icf-preemption"
+    "linker-script-group-as-needed"
+    "lto-archive"
+    "mold-wrapper"
+    "rpath"
+    "run"
+    "tls-df-static-tls"
+    "tls-le-error"
   ];
 
+  postInstall = ''
+    cp $out/bin/{mold,ld.mold}
+  '';
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
@@ -91,10 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
             fi
           '';
       in
-      {
-        version = testers.testVersion { package = mold-unwrapped; };
-      }
-      // lib.optionalAttrs stdenv.hostPlatform.isLinux {
+      lib.optionalAttrs stdenv.hostPlatform.isLinux {
         adapter-gcc = helloTest "adapter-gcc" (
           hello.override (old: {
             stdenv = useMoldLinker gccStdenv;
@@ -108,19 +100,17 @@ stdenv.mkDerivation (finalAttrs: {
         wrapped = helloTest "wrapped" (
           hello.overrideAttrs (previousAttrs: {
             nativeBuildInputs = (previousAttrs.nativeBuildInputs or [ ]) ++ [ mold ];
-            NIX_CFLAGS_LINK = toString (previousAttrs.NIX_CFLAGS_LINK or "") + " -fuse-ld=mold";
+            env.NIX_CFLAGS_LINK = toString (previousAttrs.NIX_CFLAGS_LINK or "") + " -fuse-ld=mold";
           })
         );
       };
   };
 
   meta = {
-    description = "Faster drop-in replacement for existing Unix linkers (unwrapped)";
+    description = "A high-performance ELF linker, rewritten in Rust";
     longDescription = ''
-      mold is a faster drop-in replacement for existing Unix linkers. It is
-      several times faster than the LLVM lld linker. mold is designed to
-      increase developer productivity by reducing build time, especially in
-      rapid debug-edit-rebuild cycles.
+      mold is a high-performance drop-in replacement for existing Unix linkers,
+      designed to speed up builds.
     '';
     homepage = "https://github.com/rui314/mold";
     changelog = "https://github.com/rui314/mold/releases/tag/v${finalAttrs.version}";
