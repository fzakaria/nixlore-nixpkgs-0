From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mold: switch to wrapped by default
Date: Fri, 21 Nov 2025 10:52:53 +0000
Message-ID: <461050.c3562489194@nixpkgs.nixlore.dev>
In-Reply-To: <461050@nixpkgs.nixlore.dev>
References: <461050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461050#issuecomment-3562489194
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe something like this:
```diff
diff --git i/pkgs/by-name/mo/mold-unwrapped/package.nix w/pkgs/by-name/mo/mold-unwrapped/package.nix
index 6c8d2f36e645..19e84179b7de 100644
--- i/pkgs/by-name/mo/mold-unwrapped/package.nix
+++ w/pkgs/by-name/mo/mold-unwrapped/package.nix
@@ -20,6 +20,7 @@
   runCommandCC,
   testers,
   useMoldLinker,
+  pkgsCross,
 
   versionCheckHook,
 }:
@@ -91,16 +92,26 @@ stdenv.mkDerivation (finalAttrs: {
               exit 1
             fi
           '';
+        crossTest = platform: platform.mold-unwrapped.tests.helloTest "adapter-${platform.stdenv.hostPlatform.system}" (
+          platform.hello.override (old: {
+            stdenv = platform.useMoldLinker platform.stdenv;
+          })
+        );
       in
       {
         version = testers.testVersion { package = mold-unwrapped; };
       }
       // lib.optionalAttrs stdenv.hostPlatform.isLinux {
+        inherit helloTest;
         adapter-gcc = helloTest "adapter-gcc" (
           hello.override (old: {
             stdenv = useMoldLinker gccStdenv;
           })
         );
+        adapter-gnu64 = crossTest pkgsCross.gnu64;
+        adapter-musl64 = crossTest pkgsCross.musl64;
+        adapter-aarch64-multiplatformm = crossTest pkgsCross.aarch64-multiplatform;
+        adapter-riscv64 = crossTest pkgsCross.riscv64;
         adapter-llvm = helloTest "adapter-llvm" (
           hello.override (old: {
             stdenv = useMoldLinker clangStdenv;
```
Not sure if that isn't too expensive tho.
