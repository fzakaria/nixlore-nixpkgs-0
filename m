From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/development/compilers/llvm: use makeScopeWithSplicing
Date: Sat, 25 Oct 2025 18:00:00 +0000
Message-ID: <445668.rc2462973409@nixpkgs.nixlore.dev>
In-Reply-To: <445668.rc2455293943@nixpkgs.nixlore.dev>
References: <445668@nixpkgs.nixlore.dev> <445668.rc2455293943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445668#discussion_r2462973409
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
> @@ -59,19 +60,19 @@ let
> [...]
>                version
>                patchesFn
> +              bootBintools
> +              bootBintoolsNoLibc
>                ;
> +
> +            buildLlvmPackages = buildPackages."llvmPackages_${attrName}";
> +            targetLlvmPackages = targetPackages."llvmPackages_${attrName}" or llvmPackages."${attrName}";

I’ve adjusted this. I of course forgot that `.overrideScope` does not override the spliced versions at all, which is tragic, but means that we don’t have to worry about rebuilds here. I also didn’t realize that we don’t get `__spliced` in `self`, which is tragic. But this is still slightly cleaner and simpler.
