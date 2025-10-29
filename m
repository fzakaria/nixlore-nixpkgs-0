From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.paddlepaddle: 3.0.0 -> 3.2.0
Date: Wed, 29 Oct 2025 00:03:05 +0000
Message-ID: <456329.rc2471394261@nixpkgs.nixlore.dev>
In-Reply-To: <456329.rc2471381567@nixpkgs.nixlore.dev>
References: <456329@nixpkgs.nixlore.dev> <456329.rc2471381567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456329#discussion_r2471394261
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paddlepaddle/default.nix b/pkgs/development/python-modules/paddlepaddle/default.nix
> @@ -75,40 +84,47 @@ buildPythonPackage {
> [...]
> +        fixRunPath $out/${python.sitePackages}/paddle/libs/lib*.so
> +      ''
> +    )
> +    + ''
> +      substituteInPlace $out/bin/paddle \
> +        --replace-fail "/bin/bash" "${lib.getExe bash}" \
> +        --replace-fail "python -"  "${lib.getExe (python.withPackages (ps: with ps; [ distutils ]))} -"
> +      sed -i '/# Check python lib installed or not./,/^fi$/d' $out/bin/paddle

Remove the use of pip, it checks whether pip is installed, and checks the paddlepaddle version through pip
