From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pricehist: Relax the lxml constraint
Date: Sun, 16 Nov 2025 03:37:48 +0000
Message-ID: <461878.rc2531114597@nixpkgs.nixlore.dev>
In-Reply-To: <461878.patch.a3a882a9cb25@nixpkgs.nixlore.dev>
References: <461878@nixpkgs.nixlore.dev> <461878.patch.a3a882a9cb25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461878#discussion_r2531114597
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/pricehist/package.nix b/pkgs/by-name/pr/pricehist/package.nix
> @@ -16,6 +16,11 @@ python3Packages.buildPythonApplication rec {
>      hash = "sha256-SBRJxNnA+nOxO6h97WZZHwhxoXeNtb5+rDayn4Hw6so=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail 'lxml = "^5.1.0"' 'lxml = ">=5.1.0"'

Why not just use `pythonRelaxDeps = [ "lxml" ];`?
