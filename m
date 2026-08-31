From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.litellm: 1.97.0 -> 1.98.0
Date: Mon, 31 Aug 2026 01:35:10 +0000
Message-ID: <557939.rc3891164016@nixpkgs.nixlore.dev>
In-Reply-To: <557939.patch.e9dd2f8dc0cc@nixpkgs.nixlore.dev>
References: <557939@nixpkgs.nixlore.dev> <557939.patch.e9dd2f8dc0cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557939#discussion_r3891164016
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/litellm/default.nix b/pkgs/development/python-modules/litellm/default.nix
> @@ -94,11 +94,13 @@ buildPythonPackage rec {
> 
>    postPatch = ''
>      substituteInPlace pyproject.toml \
> -      --replace-fail "maturin==1.9.4" "maturin==${maturin.version}"
> +      --replace-fail "maturin==1.9.4" "maturin==${maturin.version}" \
> +      --replace-fail "boto3>=1.43.1,<2.0" "boto3==${boto3.version}"

ok pr looks good and everything is building, but boto3 is a python dependencies, there is already a pythonRelaxDeps block, why not just add boto in there ?
I'm saying because the replace-fail is not the way to do this for python dependencies, this will lead to people asking why it was done this way and not the standard way.
Happy to merge after that.
