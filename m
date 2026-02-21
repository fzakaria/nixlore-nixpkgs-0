From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: eliminate unnecessary `__curPos` usage in nixpkgs
Date: Sat, 21 Feb 2026 21:59:49 +0000
Message-ID: <491160.rc2836713318@nixpkgs.nixlore.dev>
In-Reply-To: <491160.patch.ec813775ca01@nixpkgs.nixlore.dev>
References: <491160@nixpkgs.nixlore.dev> <491160.patch.ec813775ca01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491160#discussion_r2836713318
X-GitHub-Login: SigmaSquadron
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

I don't understand this line, maybe @SuperSandro2000 can have a look to check if this is correct. Shouldn't it be wrapped in curly brackets? It feels weird to hardcode a path like that.
