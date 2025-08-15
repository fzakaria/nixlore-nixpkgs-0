From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Full: obsolete and remove
Date: Fri, 15 Aug 2025 08:39:00 +0000
Message-ID: <433833.rc2278543271@nixpkgs.nixlore.dev>
In-Reply-To: <433833.rc2277988270@nixpkgs.nixlore.dev>
References: <433833@nixpkgs.nixlore.dev> <433833.rc2277988270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433833#discussion_r2278543271
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tkinter/default.nix b/pkgs/development/python-modules/tkinter/default.nix
> @@ -1,34 +1,62 @@
> [...]
> +    mkdir $NIX_BUILD_TOP/tkinter
> +
> +    cp -v  Modules/{_tkinter.c,tkinter.h} ../tkinter/
> +    cp -rv Modules/clinic ../tkinter/
> +    cp -rv Lib/tkinter ../tkinter/
> +
> +    pushd $NIX_BUILD_TOP/tkinter
> +    cp ${./pyproject.toml} ./pyproject.toml

+1 for `replaceVars`, but i'd agree to otherwise don't try to be too fancy
