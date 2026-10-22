From: "Gordon01" <Gordon01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazarus: add darwin support
Date: Thu, 22 Oct 2026 07:48:55 +0000
Message-ID: <577194.rc4345792976@nixpkgs.nixlore.dev>
In-Reply-To: <577194.rc4345714317@nixpkgs.nixlore.dev>
References: <577194@nixpkgs.nixlore.dev> <577194.rc4345714317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577194#discussion_r4345792976
X-GitHub-Login: Gordon01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/fpc/lazarus.nix b/pkgs/development/compilers/fpc/lazarus.nix
> @@ -40,9 +40,54 @@ let
> [...]
> +        "-lgdk-3"
> +        "-lgdk_pixbuf-2.0"
> +        "-lglib-2.0"
> +        "-lgtk-3"
> +        "-lpango-1.0"
> +        "-lharfbuzz"
> +        "-lharfbuzz-gobject"
> +      ]

Previously they were passed in `env.NIX_LDFLAGS`. I moved linux ones as-is. Easier to work with conditionals on lists, so I moved flags into separate let binding. 

`env.NIX_LDFLAGS` was replaced by `export NIX_LDFLAGS="${toString linkerFlags}"`
