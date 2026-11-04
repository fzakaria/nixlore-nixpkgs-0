From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] lib.modules: further performance cleanups
Date: Wed, 04 Nov 2026 19:15:40 +0000
Message-ID: <583020.rc4472139633@nixpkgs.nixlore.dev>
In-Reply-To: <583020.rc4469120348@nixpkgs.nixlore.dev>
References: <583020@nixpkgs.nixlore.dev> <583020.rc4469120348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583020#discussion_r4472139633
X-GitHub-Login: llakala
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

I prefer less function calls here.
