From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.litellm: 1.97.0 -> 1.98.0
Date: Mon, 31 Aug 2026 05:08:40 +0000
Message-ID: <557939.rc3891857780@nixpkgs.nixlore.dev>
In-Reply-To: <557939.rc3891164016@nixpkgs.nixlore.dev>
References: <557939@nixpkgs.nixlore.dev> <557939.rc3891164016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557939#discussion_r3891857780
X-GitHub-Login: vs49688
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

Because I didn't know about pythonRelaxDeps, I'll fix this up after work
