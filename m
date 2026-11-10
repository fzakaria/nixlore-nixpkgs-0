From: "aljazerzen" <aljazerzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zensical: 0.0.72 -> 0.1.0
Date: Tue, 10 Nov 2026 06:49:26 +0000
Message-ID: <585771.rc4521927437@nixpkgs.nixlore.dev>
In-Reply-To: <585771.patch.dccc4b3a718d@nixpkgs.nixlore.dev>
References: <585771@nixpkgs.nixlore.dev> <585771.patch.dccc4b3a718d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585771#discussion_r4521927437
X-GitHub-Login: aljazerzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zensical/default.nix b/pkgs/development/python-modules/zensical/default.nix
> @@ -19,28 +20,40 @@
> [...]
> +    version = "0.0.41";
> +    pyproject = true;
> +    src = fetchPypi {
> +      inherit (finalAttrs) pname version;
> +      hash = "sha256-ImjjUzouGG63tn3MjM2/xZlP4RTNqTgqUF8wYlbfPYg=";
> +    };
> +    build-system = [ hatchling ];
> +  });

Oh, nice - zensical_ui is now also published to pypi? I think we might be able to use GitHub src directly.

Previously they has some packaging step that used a cloned repo of ui and copied files into zensical release dir and then published that to pypi. That's why we used pypi. Now, this is no longer the case.

> It's generally preferable to fetch src directly from the repo and not from PyPI. Use fetchPypi when there's a clear technical reason to do so.
