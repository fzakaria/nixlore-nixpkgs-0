From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windows: makeScope -> makeScopeWithSplicing
Date: Thu, 16 Oct 2025 13:45:00 +0000
Message-ID: <447492.rc2435983560@nixpkgs.nixlore.dev>
In-Reply-To: <447492.rc2435959446@nixpkgs.nixlore.dev>
References: <447492@nixpkgs.nixlore.dev> <447492.rc2435959446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447492#discussion_r2435983560
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/windows/default.nix b/pkgs/os-specific/windows/default.nix
> @@ -2,50 +2,56 @@
> [...]
> +
> +      mingw_w64 = callPackage ./mingw-w64 {
> +        stdenv = pkgs.stdenvNoLibc;
> +      };
> +
> +      # FIXME untested with llvmPackages_16 was using llvmPackages_8
> +      crossThreadsStdenv = pkgs.overrideCC pkgs.stdenvNoLibc (
> +        if pkgs.buildPackages.stdenv.hostPlatform.useLLVM or false then

Or really just `stdenv` like before.
