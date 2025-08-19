From: "psionic-k" <psionic-k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia Open Source module doesn't forward kernelModuleMakeFlags
Date: Tue, 19 Aug 2025 07:05:15 +0000
Message-ID: <434434.c3199495706@nixpkgs.nixlore.dev>
In-Reply-To: <434434@nixpkgs.nixlore.dev>
References: <434434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434434#issuecomment-3199495706
X-GitHub-Login: psionic-k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I discovered that how I was overriding the kernel was problematic, resulting in two distinct kernel builds?  In any case, I fixed it properly, but then the module is still not installed, and everything I can determine about how `kernelPackagesFor` constructs `nvidiaPackages` and thereby `...beta.open` etc makes me believe there's a problem.  

Here's my updated kernel overlay that at least seems to construct kernelPackages properly:
```nix
  kernelOverlay = (final: prev: {
    linuxPackages_latest = prev.linuxPackages_latest.extend (kfinal: kprev: {
      kernel = (kprev.kernel.override {
        modDirVersion = "6.16.0-Clang";
        # modDirVersion = "6.16.0-GCC";
        extraMakeFlags = [
          # Clang/llvm flags
          "KCFLAGS+=-O3"
          "KCFLAGS+=-mtune=znver2"
          "KCFLAGS+=-march=znver2"
          "KCFLAGS+=-Wno-unused-command-line-argument"
          "CC=${pkgs.llvmPackages.clang-unwrapped}/bin/clang"
          "AR=${pkgs.llvm}/bin/llvm-ar"
          "NM=${pkgs.llvm}/bin/llvm-nm"
          "LD=${pkgs.lld}/bin/ld.lld"
          "LLVM=1"

          # For debugging builds.  Higher numbers available.
          # "KCFLAGS+=V=1"
          # "KCFLAGS+=W=1"
        ];

        stdenv = llvmKernelStdenv;

        # Config generation failing usually corresponds to your config begin ed>
        # in the output due to the incompatible options and therefore also fail>
        # ignoreConfigErrors = true;

        # Start with an all-no config.  It is slightly easiler to pull together
        # enough options to get this running than to whittle down the defaults.>
        # However, it is still a lot and you may miss some that are more import>
        # than what you gain by starting from a clean slate.  
        # defconfig = "allnoconfig LLVM=1 ARCH=x86_64";

        # Be sure to always use defaults compatible with the intended host
        defconfig = "defconfig LLVM=1 ARCH=x86_64";
      });
    });
  });
```

I'm obtaining nvidia as shown above.  It does not result in an installed driver unless I rely on:
```nix
boot.extraModulePackages = [ config.hardware.nvidia.package ];
```

It works, but why would it be necessary?

In any case, since the flags in open don't seem to propagate in from nvidiaPackages, which does definitely receive the kernel flags, I'm having to do this override at all.  In the GCC build when I do not do the override, everything just works, so this is a slight blocker for probably all out of tree modules building on an LLVM kernel?
