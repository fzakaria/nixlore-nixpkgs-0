From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: eliminate unnecessary `__curPos` usage in nixpkgs
Date: Thu, 19 Mar 2026 18:47:22 +0000
Message-ID: <491160.rc2962047182@nixpkgs.nixlore.dev>
In-Reply-To: <491160.rc2836713318@nixpkgs.nixlore.dev>
References: <491160@nixpkgs.nixlore.dev> <491160.rc2836713318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491160#discussion_r2962047182
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/wine/sources.nix b/pkgs/applications/emulators/wine/sources.nix
> @@ -61,7 +61,7 @@ let
>          nix
>        ]
>      }
> -    sources_file=${__curPos.file}
> +    sources_file=./pkgs/applications/emulators/wine/sources.nix

This is correct as-is. The update scripts always run from the nixpkgs root, so the relative path works both for nix-instantiate (which accepts it as a Nix path) and for sed -i in do_update. The old __curPos.file gave an absolute path to the same file, so this is just swapping absolute for relative. No curly brackets needed here since it's a plain shell variable assignment, not a Nix interpolation.
