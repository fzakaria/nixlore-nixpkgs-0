From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scikit-base: 0.12.6 -> 0.13.0
Date: Wed, 15 Oct 2025 22:47:40 +0000
Message-ID: <452128.rc2434151960@nixpkgs.nixlore.dev>
In-Reply-To: <452128.patch.b8a82c51eb95@nixpkgs.nixlore.dev>
References: <452128@nixpkgs.nixlore.dev> <452128.patch.b8a82c51eb95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452128#discussion_r2434151960
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pykalman/default.nix b/pkgs/development/python-modules/pykalman/default.nix
> @@ -29,6 +29,11 @@ buildPythonPackage rec {
>      scikit-base
>    ];
> 
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail 'scikit-base<0.13.0' 'scikit-base>=0.12.0'
> +  '';
> +

Have you tried using `pythonRelaxDeps` instead?
