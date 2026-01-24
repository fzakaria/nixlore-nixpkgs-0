From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] brotab: 1.4.2 -> 1.5.0
Date: Sat, 24 Jan 2026 18:35:32 +0000
Message-ID: <483416.rc2724476920@nixpkgs.nixlore.dev>
In-Reply-To: <483416.rc2724468416@nixpkgs.nixlore.dev>
References: <483416@nixpkgs.nixlore.dev> <483416.rc2724468416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483416#discussion_r2724476920
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brotab/package.nix b/pkgs/by-name/br/brotab/package.nix
> @@ -34,14 +24,28 @@ python3Packages.buildPythonApplication rec {
> [...]
> +    "requests"
> +    "werkzeug"
> +    "setuptools"
> +  ];
> +
> +  postInstall = ''
> +    substituteInPlace $out/config/*json \
> +      --replace-fail '$PWD/brotab_mediator.py' $out/bin/brotab

Right, thanks!
