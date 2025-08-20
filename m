From: "SaltyKitkat" <SaltyKitkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxManualConfig: kernelPatches are not applied in patchPhase
Date: Wed, 20 Aug 2025 12:25:48 +0000
Message-ID: <435248.c3206101103@nixpkgs.nixlore.dev>
In-Reply-To: <435248@nixpkgs.nixlore.dev>
References: <435248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435248#issuecomment-3206101103
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My kernel configuration:
```nix
pkgs.linuxManualConfig
    (
      let
        majorv = "6";
        minorv = "16";
        msha256 = "sha256-Gkvi/mtSRqpKyJh6ikrzTEKo3X0ItGq0hRa8wb77zYM=";
        pversion = "1";
        psha256 = "sha256-m5e0lxuqU4lxFcr4/Pv1dxLprhxf5FKHnzYeMXtLGQs=";
        mversion = "${majorv}.${minorv}";
        noBintools = {
          bootBintools = null;
          bootBintoolsNoLibc = null;
        };
        llvm = pkgs.pkgsBuildBuild.llvmPackages_latest;
        buildLLVM = llvm.override noBintools;
        hostLLVM = llvm.override noBintools;
        ccachellvmStdenv = (llvm_std: overrideCC llvm_std.stdenv (buildPackages.ccacheWrapper.override {
          cc = llvm_std.clangUseLLVM;
        }));
        buildCcache = ccachellvmStdenv buildLLVM;
        hostCcache = ccachellvmStdenv hostLLVM;
      in
      rec {
        inherit lib;
        version = "${mversion}.${pversion}";
        configfile = kernelConfig;
        allowImportFromDerivation = true;
        src = fetchurl {
          url = "https://mirrors.tuna.tsinghua.edu.cn/kernel/v${majorv}.x/linux-${mversion}.tar.xz";
          sha256 = msha256;
        };
        stdenv = buildCcache;
        kernelPatches = [
          rec {
            name = "mainline";
            patch = fetchurl {
              name = "linux-${name}-${version}.patch";
              url = "https://cdn.kernel.org/pub/linux/kernel/v${majorv}.x/patch-${version}.xz";
              sha256 = psha256;
              postFetch = ''
                mv $out $out.xz
                xz -d $out.xz
              '';
              # url = "https://git.kernel.org/torvalds/p/v${version}/v${mversion}";
            };
          }
          {
            name = "local_patches";
            patch = [
              # some my local kernel patches
            ];
          }
        ];
        extraMakeFlags = [
          "LLVM=1"
          "LLVM_IAS=1"
          "CC=${buildCcache.cc.cc}/bin/clang"
          "LD=${buildLLVM.lld}/bin/ld.lld"
          "HOSTLD=${hostLLVM.lld}/bin/ld.lld"
          "AR=${buildLLVM.llvm}/bin/llvm-ar"
          "HOSTAR=${hostLLVM.llvm}/bin/llvm-ar"
          "NM=${buildLLVM.llvm}/bin/llvm-nm"
          "STRIP=${buildLLVM.llvm}/bin/llvm-strip"
          "OBJCOPY=${buildLLVM.llvm}/bin/llvm-objcopy"
          "OBJDUMP=${buildLLVM.llvm}/bin/llvm-objdump"
          "READELF=${buildLLVM.llvm}/bin/llvm-readelf"
          "HOSTCC=${hostCcache.cc}/bin/clang"
          "HOSTCXX=${hostCcache.cc}/bin/clang++"
        ];
      }
    )
```
