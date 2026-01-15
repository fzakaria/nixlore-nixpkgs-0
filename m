From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tinygrad: 0.11.0 -> 0.12.0
Date: Thu, 15 Jan 2026 10:27:33 +0000
Message-ID: <479427.rc2693825173@nixpkgs.nixlore.dev>
In-Reply-To: <479427.rc2693376676@nixpkgs.nixlore.dev>
References: <479427@nixpkgs.nixlore.dev> <479427.rc2693376676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479427#discussion_r2693825173
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
> @@ -56,72 +58,60 @@
> [...]
> -        --replace-fail \
> -        '"-I/usr/local/cuda/include", "-I/usr/include", "-I/opt/cuda/include"' \
> -        '"-I${lib.getDev cudaPackages.cuda_cudart}/include/"'
> -    ''
> -    + lib.optionalString rocmSupport ''
> -      substituteInPlace tinygrad/runtime/autogen/hip.py \
> -        --replace-fail "/opt/rocm/" "${rocmPackages.clr}/"
> +        # Use the unwrapped variant to enable the "native" features currently unavailable in the sandbox

NB: this was there before this PR.

When using the regular (wrapped) `clang`, several tests fail with:
```
sym = '__extendhfsf2', libs = []

    def link_sym(sym:str, libs:list[str]) -> int:
      for lib in libs:
        try: return unwrap(ctypes.cast(getattr(ctypes.CDLL(ctypes.util.find_library(lib)), sym), ctypes.c_void_p).value)
        except (OSError, AttributeError): pass
>     raise RuntimeError(f'Attempting to relocate against an undefined symbol {sym}')
E     RuntimeError: Attempting to relocate against an undefined symbol __extendhfsf2

tinygrad/runtime/support/elf.py:13: RuntimeError
----------------------------- Captured stderr call -----------------------------
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
Warning: supplying the --target x86_64-none-unknown-elf != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
clang: warning: argument unused during compilation: '-fstack-clash-protection' [-Wunused-command-line-argument]
clang: warning: argument unused during compilation: '--gcc-toolchain=/nix/store/qarrb8yfby1yyypm32vabzgxgq3w41ma-gcc-15.2.0' [-Wunused-command-line-argument]
```
