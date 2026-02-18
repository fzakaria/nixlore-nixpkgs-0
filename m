From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.spacy: replace typer-slim with typer
Date: Wed, 18 Feb 2026 22:24:22 +0000
Message-ID: <491832.rc2824748600@nixpkgs.nixlore.dev>
In-Reply-To: <491832.rc2824239685@nixpkgs.nixlore.dev>
References: <491832@nixpkgs.nixlore.dev> <491832.rc2824239685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491832#discussion_r2824748600
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spacy/default.nix b/pkgs/development/python-modules/spacy/default.nix
> @@ -45,18 +45,23 @@
> [...]
> -    tag = "release-v${version}";
> +    tag = "release-v${finalAttrs.version}";
>      hash = "sha256-pLn3fq6SDstkRIv+1fj1yEGTlAd1IAiVgRu25CnEV8E=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace requirements.txt --replace-fail "typer-slim" "typer"
> +    substituteInPlace setup.cfg --replace-fail "typer-slim" "typer"

Thank you. Done.
