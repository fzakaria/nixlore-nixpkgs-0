From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Full: obsolete and remove
Date: Sun, 17 Aug 2025 01:24:30 +0000
Message-ID: <433833.rc2280673335@nixpkgs.nixlore.dev>
In-Reply-To: <433833.rc2277988270@nixpkgs.nixlore.dev>
References: <433833@nixpkgs.nixlore.dev> <433833.rc2277988270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433833#discussion_r2280673335
X-GitHub-Login: mweinelt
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

AIUI That would require me making the pyproject.toml file a patch, or am I missing anything?
