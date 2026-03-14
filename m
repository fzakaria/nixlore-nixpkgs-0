From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-{rebuild,install}: use system.nix
Date: Sat, 14 Mar 2026 21:34:11 +0000
Message-ID: <493229.rc2935856225@nixpkgs.nixlore.dev>
In-Reply-To: <493229@nixpkgs.nixlore.dev>
References: <493229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493229#discussion_r2935856225
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
> @@ -369,7 +366,7 @@ def execute(argv: list[str]) -> None:
>              )
>  
>          case Action.EDIT:
> -            services.edit(flake=flake, grouped_nix_args=grouped_nix_args)
> +            services.edit(build_attr, flake=flake, grouped_nix_args=grouped_nix_args)

Use named params:

```suggestion
            services.edit(build_attr=build_attr, flake=flake, grouped_nix_args=grouped_nix_args)
```
