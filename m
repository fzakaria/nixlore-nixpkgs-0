From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiny-cuda-nn: fix build
Date: Thu, 30 Jul 2026 08:12:48 +0000
Message-ID: <541375.rc3681092874@nixpkgs.nixlore.dev>
In-Reply-To: <541375.patch.74e93976ac41@nixpkgs.nixlore.dev>
References: <541375@nixpkgs.nixlore.dev> <541375.patch.74e93976ac41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541375#discussion_r3681092874
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tiny-cuda-nn/package.nix b/pkgs/by-name/ti/tiny-cuda-nn/package.nix
> @@ -59,6 +59,13 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-m73lnXufFQOoYHko8x/gIT2UAuHADAGRxVqDSbW+KlY=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace bindings/torch/setup.py \
> +      --replace-fail \
> +      "from pkg_resources import parse_version" \
> +      "from packaging.version import Version as parse_version"

```suggestion
        "from pkg_resources import parse_version" \
        "from packaging.version import Version as parse_version"
```
turbo-nit. Otherwise LGTM
