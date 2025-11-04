From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kernel: fix clang builds
Date: Tue, 04 Nov 2025 22:51:19 +0000
Message-ID: <449516.c3488284877@nixpkgs.nixlore.dev>
In-Reply-To: <449516@nixpkgs.nixlore.dev>
References: <449516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449516#issuecomment-3488284877
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm @alyssais after revisiting it looks like HOSTCC with pkgsLLVM is still a GCC, defeating @kloenk's objective?

I'm not sure if it's feasible to have a package-set where localSystem (IIUC) also has isLLVM=true.

After more messing around I realized that with

```diff
diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
index 806cf214b4ea..aba5474989bf 100644
--- a/pkgs/development/compilers/llvm/common/default.nix
+++ b/pkgs/development/compilers/llvm/common/default.nix
@@ -225,10 +225,12 @@ makeScopeWithSplicing' {
         libcxx = null;
         extraPackages = [ targetLlvmPackages.compiler-rt ];
         extraBuildCommands = mkExtraBuildCommands cc;
+        bintools = self.bintools;
       };
 
       libcxxClang = wrapCCWith rec {
         cc = self.clang-unwrapped;
+        bintools = self.bintools;
         libcxx = targetLlvmPackages.libcxx;
         extraPackages = [ targetLlvmPackages.compiler-rt ];
         extraBuildCommands = mkExtraBuildCommands cc;
@@ -238,6 +240,7 @@ makeScopeWithSplicing' {
       # continues to use the libc++ from LLVM.
       systemLibcxxClang = wrapCCWith rec {
         cc = self.clang-unwrapped;
+        bintools = self.bintools;
         libcxx = darwin.libcxx;
         extraPackages = [ targetLlvmPackages.compiler-rt ];
         extraBuildCommands = mkExtraBuildCommands cc;
```

I do get a working kernel build with everything being LLVM by overriding the kernel's stdenv to be `llvmPackages.stdenv`:

```nix
with import ./. {};
pkgsCross.aarch64-multiplatform.callPackage (
  { linux, llvmPackages }:
  (linux.override { inherit (llvmPackages) stdenv; })
) {}
```

This results in the following make flags:

```
[
  "CC=/nix/store/w7iw7bcj4y2xw7vfnibmygaqkv300krg-clang-21.1.2/bin/clang",
  "LD=/nix/store/h3bj0da6261rrcbndbr2pzh52i5cyyqy-llvm-binutils-21.1.2/bin/aarch64-unknown-linux-gnu-ld",
  "AR=/nix/store/fq8hmhhpvl13x80rkd27nzqa64lsh1qi-aarch64-unknown-linux-gnu-clang-wrapper-21.1.2/bin/aarch64-unknown-linux-gnu-ar",
  "NM=/nix/store/fq8hmhhpvl13x80rkd27nzqa64lsh1qi-aarch64-unknown-linux-gnu-clang-wrapper-21.1.2/bin/aarch64-unknown-linux-gnu-nm",
  "STRIP=/nix/store/h3bj0da6261rrcbndbr2pzh52i5cyyqy-llvm-binutils-21.1.2/bin/aarch64-unknown-linux-gnu-strip",
  "OBJCOPY=/nix/store/fq8hmhhpvl13x80rkd27nzqa64lsh1qi-aarch64-unknown-linux-gnu-clang-wrapper-21.1.2/bin/aarch64-unknown-linux-gnu-objcopy",
  "OBJDUMP=/nix/store/fq8hmhhpvl13x80rkd27nzqa64lsh1qi-aarch64-unknown-linux-gnu-clang-wrapper-21.1.2/bin/aarch64-unknown-linux-gnu-objdump",
  "READELF=/nix/store/fq8hmhhpvl13x80rkd27nzqa64lsh1qi-aarch64-unknown-linux-gnu-clang-wrapper-21.1.2/bin/aarch64-unknown-linux-gnu-readelf",
  "HOSTCC=/nix/store/44sf47wrq4ny5sh5jlicwbsk8958q8yd-clang-wrapper-21.1.2/bin/cc",
  "HOSTCXX=/nix/store/44sf47wrq4ny5sh5jlicwbsk8958q8yd-clang-wrapper-21.1.2/bin/c++",
  "HOSTAR=/nix/store/p72zp6fvda88l721zhmzk6sf11a9pn6h-llvm-binutils-wrapper-21.1.2/bin/ar",
  "HOSTLD=/nix/store/p72zp6fvda88l721zhmzk6sf11a9pn6h-llvm-binutils-wrapper-21.1.2/bin/ld",
  "ARCH=arm64",
  "CROSS_COMPILE=aarch64-unknown-linux-gnu-",
  "CFLAGS_MODULE=-I/nix/store/v675rn0c8v3b142wchc974xs2az1mss3-clang-21.1.2-lib/lib/clang/21/include",
  "CFLAGS_KERNEL=-I/nix/store/v675rn0c8v3b142wchc974xs2az1mss3-clang-21.1.2-lib/lib/clang/21/include"
]
```

Builds pass and CC Wrapper tests as well.

Now, while I do understand how everything plays together here, I still feel I left my comfort zone and I have a hard time estimating the impact of the diff above.

So I'd be curious @alyssais what you think of this (also cc @RossComputerGuy ).
