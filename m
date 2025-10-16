From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windows: makeScope -> makeScopeWithSplicing
Date: Thu, 16 Oct 2025 14:48:13 +0000
Message-ID: <447492.rc2436309526@nixpkgs.nixlore.dev>
In-Reply-To: <447492.rc2435721890@nixpkgs.nixlore.dev>
References: <447492@nixpkgs.nixlore.dev> <447492.rc2435721890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447492#discussion_r2436309526
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/windows/default.nix b/pkgs/os-specific/windows/default.nix
> @@ -2,50 +2,56 @@
> [...]
> +      };
> +
> +      # FIXME untested with llvmPackages_16 was using llvmPackages_8
> +      crossThreadsStdenv = pkgs.overrideCC pkgs.stdenvNoLibc (
> +        if pkgs.buildPackages.stdenv.hostPlatform.useLLVM or false then
> +          pkgs.buildPackages.llvmPackages.clangNoLibcxx
> +        else
> +          pkgs.buildPackages.gccWithoutTargetLibc.override (old: {

> pkgsCross.x86_64-windows.windows

`x86_64-windows` is MSVC windows which is not supported yet.
