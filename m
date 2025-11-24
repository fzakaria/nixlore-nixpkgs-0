From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dfmt: migrate to pyproject build
Date: Mon, 24 Nov 2025 01:35:44 +0000
Message-ID: <464418.rc2554480819@nixpkgs.nixlore.dev>
In-Reply-To: <464418.patch.dfe9e8f33796@nixpkgs.nixlore.dev>
References: <464418@nixpkgs.nixlore.dev> <464418.patch.dfe9e8f33796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464418#discussion_r2554480819
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/df/dfmt/package.nix b/pkgs/by-name/df/dfmt/package.nix
> @@ -1,31 +1,33 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "poetry.masonry.api" "poetry.core.masonry.api" \
> +      --replace-fail "poetry>=0.12" "poetry-core>=1.0.0"
> +  '';
> +
> +  build-system = [ python3Packages.poetry-core ];
> +

While you are at it, could you also try running test with `pytest test_dfmt.py`?
