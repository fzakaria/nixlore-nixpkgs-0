From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/development/compilers/llvm: use makeScopeWithSplicing
Date: Thu, 23 Oct 2025 15:29:42 +0000
Message-ID: <445668.rc2455629087@nixpkgs.nixlore.dev>
In-Reply-To: <445668.rc2455464957@nixpkgs.nixlore.dev>
References: <445668@nixpkgs.nixlore.dev> <445668.rc2455464957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445668#discussion_r2455629087
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/llvm/default.nix b/pkgs/development/rocm-modules/6/llvm/default.nix
> @@ -258,13 +279,8 @@ let
> [...]
> -  inherit (llvmPackagesRocm) libcxx;
> -  inherit args;
> -  # Pass through original attrs for debugging where non-overridden llvm/clang is getting used
> -  # llvm-orig = llvmPackagesRocm.llvm; # nix why-depends --derivation .#rocmPackages.clr .#rocmPackages.llvm.llvm-orig
> -  # clang-orig = llvmPackagesRocm.clang; # nix why-depends --derivation .#rocmPackages.clr .#rocmPackages.llvm.clang-orig
> -  llvm = llvmPackagesRocm.llvm.overrideAttrs (old: {
> +overrideLlvmPackagesRocm (s: {
> +  libllvm = (s.prev.libllvm.override { }).overrideAttrs (old: {

Either it's entirely unneeded or it's convincing nixfmt to leave indents the same.
