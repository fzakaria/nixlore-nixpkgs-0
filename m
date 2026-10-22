From: "Gordon01" <Gordon01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lazarus: add darwin support
Date: Thu, 22 Oct 2026 09:13:36 +0000
Message-ID: <577231.rc4346546754@nixpkgs.nixlore.dev>
In-Reply-To: <577231.patch.76390bb2d75d@nixpkgs.nixlore.dev>
References: <577231@nixpkgs.nixlore.dev> <577231.patch.76390bb2d75d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577231#discussion_r4346546754
X-GitHub-Login: Gordon01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/fpc/lazarus.nix b/pkgs/development/compilers/fpc/lazarus.nix
> @@ -40,9 +40,54 @@ let
> [...]
> +        "-lpango-1.0"
> +        "-lharfbuzz"
> +        "-lharfbuzz-gobject"
> +      ]
> +      ++ lib.optionals withQt [
> +        "-L${lib.getLib libqtpas}/lib"
> +        "-lQt${qtVersion}Pas"
> +      ];

from https://github.com/NixOS/nixpkgs/pull/577194#discussion_r4345792976

Previously they were passed in `env.NIX_LDFLAGS`. I moved linux ones as-is. Easier to work with conditionals on lists, so I moved flags into separate let binding. 

`env.NIX_LDFLAGS` was replaced by `export NIX_LDFLAGS="${toString linkerFlags}"`
