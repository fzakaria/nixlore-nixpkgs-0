From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.paddlepaddle: 3.0.0 -> 3.2.0
Date: Tue, 28 Oct 2025 23:58:42 +0000
Message-ID: <456329.rc2471387214@nixpkgs.nixlore.dev>
In-Reply-To: <456329.rc2471384165@nixpkgs.nixlore.dev>
References: <456329@nixpkgs.nixlore.dev> <456329.rc2471384165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456329#discussion_r2471387214
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paddlepaddle/default.nix b/pkgs/development/python-modules/paddlepaddle/default.nix
> @@ -75,40 +84,47 @@ buildPythonPackage {
> [...]
> +      ''
> +    )
> +    + ''
> +      substituteInPlace $out/bin/paddle \
> +        --replace-fail "/bin/bash" "${lib.getExe bash}" \
> +        --replace-fail "python -"  "${lib.getExe (python.withPackages (ps: with ps; [ distutils ]))} -"
> +      sed -i '/# Check python lib installed or not./,/^fi$/d' $out/bin/paddle
> +      sed -i 's/^INSTALLED_VERSION=.*/INSTALLED_VERSION="3.2.0"/' $out/bin/paddle

You can easily use `substituteInPlace` here:
```
--replace-fail 'INSTALLED_VERSION=' 'INSTALLED_VERSION="${version}" #'
