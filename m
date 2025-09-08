From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.netaddr: fix static build
Date: Mon, 08 Sep 2025 01:34:33 +0000
Message-ID: <441076.rc2328957852@nixpkgs.nixlore.dev>
In-Reply-To: <441076.rc2328928099@nixpkgs.nixlore.dev>
References: <441076@nixpkgs.nixlore.dev> <441076.rc2328928099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441076#discussion_r2328957852
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netaddr/default.nix b/pkgs/development/python-modules/netaddr/default.nix
> @@ -12,26 +12,31 @@ buildPythonPackage rec {
> [...]
>      hash = "sha256-XDw9mJW1Ubdjd5un23oDSH3B+OOzha+BmvNBrp725Io=";
>    };
>  
> -  nativeBuildInputs = [ setuptools ];
> +  # Test suite uses internal packaging._musllinux module to detect libc flavor. The module assumes
> +  # the python executable is dynamically linked - it then attempts to parse linked library name to
> +  # detect musl. It won't work on a static build.
> +  postPatch = lib.optionalString (stdenv.targetPlatform.isMusl && stdenv.targetPlatform.isStatic) ''

I would say avoiding rebuilds (especially at this scale) is a good thing but I may be vetod
