From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alot: fix build, sync python dependencies
Date: Mon, 22 Sep 2025 10:41:27 +0000
Message-ID: <444355.rc2367582421@nixpkgs.nixlore.dev>
In-Reply-To: <444355.rc2367399098@nixpkgs.nixlore.dev>
References: <444355@nixpkgs.nixlore.dev> <444355.rc2367399098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444355#discussion_r2367582421
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alot/package.nix b/pkgs/by-name/al/alot/package.nix
> @@ -35,32 +35,37 @@ buildPythonApplication rec {
> [...]
> -  ]
> -  ++ lib.optional withManpage sphinx;
> +  buildInputs = [ file ];
> +
> +  build-system =
> +    with python3Packages;
> +    [
> +      setuptools

Oh, also, TIL setuptools-scm [can apparently also be used without setuptools](https://setuptools-scm.readthedocs.io/en/latest/#with-setuptools), so that dependency on `setuptools` could also be removed in nixpkgs in the future.
