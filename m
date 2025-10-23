From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/development/compilers/llvm: use makeScopeWithSplicing
Date: Thu, 23 Oct 2025 14:58:39 +0000
Message-ID: <445668.rc2455464957@nixpkgs.nixlore.dev>
In-Reply-To: <445668.patch.210060e66cff@nixpkgs.nixlore.dev>
References: <445668@nixpkgs.nixlore.dev> <445668.patch.210060e66cff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445668#discussion_r2455464957
X-GitHub-Login: emilazy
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

Remind me what the `.override { }` is doing here? I think I knew once, but then forgot. It should of course be a no‐op, so it scares me a little if it’s not – is it related to the rebuild avoidance? Will it start being a no‐op again after we make a follow‐up change?
