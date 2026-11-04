From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] lib.modules: further performance cleanups
Date: Wed, 04 Nov 2026 14:56:23 +0000
Message-ID: <583020.rc4469120348@nixpkgs.nixlore.dev>
In-Reply-To: <583020.patch.40440ef72d40@nixpkgs.nixlore.dev>
References: <583020@nixpkgs.nixlore.dev> <583020.patch.40440ef72d40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583020#discussion_r4469120348
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1051,75 +1051,101 @@ let
> [...]
> +                column = null;
> +              }
> +            ];
> +        options =
> +          if getSubModules != null then map (setDefaultModuleLocation opt._file) getSubModules else [ ];
> +      }
> +    else
> +      foldl'

I would move this into `mergeOptionDecls'` rather than re-indenting it, but this works. Ceteris paribus I prefer the prime.
