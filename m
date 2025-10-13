From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sunpy: 7.0.1 -> 7.0.2, unbreak; python3Packages.astropy-extension-helpers: merge into python3Packages.extension-helpers
Date: Mon, 13 Oct 2025 22:56:04 +0000
Message-ID: <451089.rc2427516874@nixpkgs.nixlore.dev>
In-Reply-To: <451089.patch.843ede398e20@nixpkgs.nixlore.dev>
References: <451089@nixpkgs.nixlore.dev> <451089.patch.843ede398e20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451089#discussion_r2427516874
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sunpy/default.nix b/pkgs/development/python-modules/sunpy/default.nix
> @@ -1,67 +1,94 @@
> [...]
>      astropy-extension-helpers
> -    setuptools-scm
> +    setuptools
> +    setuptools-scm # Technically needs setuptools-scm[toml], but that's our default.
>    ];
>  
> -  propagatedBuildInputs = [
> +  strictDeps = true;

```suggestion
```

defaults to `true` in python packages.
