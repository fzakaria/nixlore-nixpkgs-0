From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild-ng: use typed CLI arguments
Date: Mon, 13 Apr 2026 18:10:10 +0000
Message-ID: <508503.rc3074914659@nixpkgs.nixlore.dev>
In-Reply-To: <508503.rc3071827934@nixpkgs.nixlore.dev>
References: <508503@nixpkgs.nixlore.dev> <508503.rc3071827934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508503#discussion_r3074914659
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
> @@ -266,55 +278,65 @@ def parser_warn(msg: str) -> None:
> [...]
>          ):
> -            parser.error(f"--store-path cannot be used with '{args.action}'")
> -        if args.flake is None:
> +            parser.error(f"--store-path cannot be used with '{action}'")
> +        if flake is None:
>              # Disable flake auto-detection since we're using a pre-built store path
> -            args.flake = False
> +            flake = False

Also, right now, I'm not very happy with this solution because it is very easy to forget about `action` and use `args.action` instead, by accident.

I think your idea about separate validators addresses this in a very nice way because we can separate the normalization process in "stages" and each stage returns a new instance of `NixOSRebuildArgs` which would be passed on to the next stage. That way, it's impossible to not use the correct value later in the "normalization chain".
