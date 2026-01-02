From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.untokenize: modernize
Date: Fri, 02 Jan 2026 23:25:50 +0000
Message-ID: <476395.rc2658541159@nixpkgs.nixlore.dev>
In-Reply-To: <476395.patch.61a940745246@nixpkgs.nixlore.dev>
References: <476395@nixpkgs.nixlore.dev> <476395.patch.61a940745246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476395#discussion_r2658541159
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/untokenize/default.nix b/pkgs/development/python-modules/untokenize/default.nix
> @@ -3,20 +3,31 @@
> [...]
> -    sha256 = "3865dbbbb8efb4bb5eaa72f1be7f3e0be00ea8b7f125c69cbd1f5fda926f37a2";
> +    hash = "sha256-OGXbu7jvtLteqnLxvn8+C+AOqLfxJcacvR9f2pJvN6I=";
>    };
>  
> +  postPatch = ''
> +    # Fix AttributeError
> +      substituteInPlace setup.py \
> +        --replace-fail 'version=version(),' 'version="${version}"',

Any way we could use `__version__` from the package version directly? Just in case we have a mismatch
