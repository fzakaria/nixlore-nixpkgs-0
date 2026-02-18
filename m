From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.spacy: replace typer-slim with typer
Date: Wed, 18 Feb 2026 20:10:12 +0000
Message-ID: <491832.rc2824239685@nixpkgs.nixlore.dev>
In-Reply-To: <491832.patch.f5ff2dc923b8@nixpkgs.nixlore.dev>
References: <491832@nixpkgs.nixlore.dev> <491832.patch.f5ff2dc923b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491832#discussion_r2824239685
X-GitHub-Login: dotlambda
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

```suggestion
    # https://github.com/explosion/spaCy/pull/13922
    substituteInPlace requirements.txt setup.cfg \
      --replace-fail typer-slim typer
```
