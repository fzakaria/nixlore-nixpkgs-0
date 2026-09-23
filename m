From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] python3Packages.openai: 2.53.0 -> 3.14.1
Date: Wed, 23 Sep 2026 17:46:55 +0000
Message-ID: <564353.rc4085516278@nixpkgs.nixlore.dev>
In-Reply-To: <564353.rc4082463233@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev> <564353.rc4082463233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353#discussion_r4085516278
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tsfresh/default.nix b/pkgs/development/python-modules/tsfresh/default.nix
> @@ -46,7 +46,7 @@ buildPythonPackage rec {
>    ];
>  
>    dependencies = [
> -    setuptools
> +    setuptools_80 # build requires pkg_resources

Yes, and then it required `setuptools<70` (!) to support `pyscaffold 3` which we don't use.

Resolved by:
1. Bumping the version to latest (0.21.2)
2. Substituting out the `setuptools` limitation and `pyscaffold` requirement.
