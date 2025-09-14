From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifstate: add docs
Date: Sun, 14 Sep 2025 18:00:42 +0000
Message-ID: <442958.rc2347470099@nixpkgs.nixlore.dev>
In-Reply-To: <442958.patch.0b7f8d45c684@nixpkgs.nixlore.dev>
References: <442958@nixpkgs.nixlore.dev> <442958.patch.0b7f8d45c684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442958#discussion_r2347470099
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/if/ifstate/package.nix b/pkgs/by-name/if/ifstate/package.nix
> @@ -12,18 +15,44 @@
> [...]
> +      cairosvg
> +    ]
> +    ++ (with python3Packages; [
> +      mkdocs-material
> +      mkdocs-glightbox
> +      mkdocs-minify-plugin
> +      pillow
> +    ]);

```suggestion
    buildInputs = with python3Packages; ([
      mkdocs-material
      mkdocs-glightbox
      mkdocs-minify-plugin
    ]
    ++ mkdocs-material.optional-dependencies.imaging);
```
