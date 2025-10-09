From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc enable-default-pie change breaks at least one exotic cross system
Date: Thu, 09 Oct 2025 02:26:13 +0000
Message-ID: <450146.c3383823845@nixpkgs.nixlore.dev>
In-Reply-To: <450146@nixpkgs.nixlore.dev>
References: <450146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450146#issuecomment-3383823845
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the newlib toolchain only provides static archives, the following patch fixes it for mmix, TBD on what other cross systems are broken.

```diff
diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index e6acca591005..74d482bea205 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -19,7 +19,7 @@
   cargo,
   staticCompiler ? false,
   enableShared ? stdenv.targetPlatform.hasSharedLibraries,
-  enableDefaultPie ? true,
+  enableDefaultPie ? stdenv.targetPlatform.hasSharedLibraries,
   enableLTO ? stdenv.hostPlatform.hasSharedLibraries,
   texinfo ? null,
   perl ? null, # optional, for texi2pod (then pod2man)
diff --git a/pkgs/development/compilers/gcc/ng/common/gcc/default.nix b/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
index 3a8250b6a2c7..e0558d23eca3 100644
--- a/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
@@ -16,6 +16,7 @@
   langObjCpp ? stdenv.targetPlatform.isDarwin,
   langJit ? false,
   enablePlugin ? lib.systems.equals stdenv.hostPlatform stdenv.buildPlatform,
+  enableDefaultPie ? stdenv.targetPlatform.hasSharedLibraries,
   runCommand,
   buildPackages,
   isl,
@@ -173,7 +174,8 @@ stdenv.mkDerivation (finalAttrs: {
     "target"
   ];
 
-  configureFlags = [
+  configureFlags =
+    [
     # Force target prefix. The behavior if `--target` and `--host` are
     # specified is inconsistent: Sometimes specifying `--target` always causes
     # a prefix to be generated, sometimes it's only added if the `--host` and
@@ -193,7 +195,6 @@ stdenv.mkDerivation (finalAttrs: {
     "--disable-multilib"
     "--disable-nls"
     "--disable-shared"
-    "--enable-default-pie"
     "--enable-languages=${
       lib.concatStrings (
         lib.intersperse "," (
@@ -220,6 +221,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-sysroot=${lib.getDev (targetPackages.libc or libc)}"
     "--with-native-system-header-dir=/include"
   ]
+  ++ lib.optional enableDefaultPie "--enable-default-pie"
   ++ lib.optionals enablePlugin [
     "--enable-plugin"
     "--enable-plugins"
```
