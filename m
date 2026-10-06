From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mealie: 3.22.0 -> 3.29.0
Date: Tue, 06 Oct 2026 16:04:15 +0000
Message-ID: <567449.rc4197630012@nixpkgs.nixlore.dev>
In-Reply-To: <567449.rc4116174967@nixpkgs.nixlore.dev>
References: <567449@nixpkgs.nixlore.dev> <567449.rc4116174967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567449#discussion_r4197630012
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
> @@ -162,10 +159,13 @@ pythonpkgs.buildPythonApplication (finalAttrs: {
> [...]
> -     --replace-fail '"setuptools==83.0.0"' '"setuptools"'
> +     --replace-fail '"setuptools==84.0.0"' '"setuptools"'
>  
>      substituteInPlace mealie/__init__.py \
>        --replace-fail '__version__ = ' '__version__ = "v${version}" #'
> +
> +    # requires unpackaged `pydantic2ts` at import time
> +    rm tests/unit_tests/test_code_generation.py

Can't get that to work :/
