From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: allow deploying closures
Date: Thu, 22 Jan 2026 10:13:53 +0000
Message-ID: <482430.rc2716221064@nixpkgs.nixlore.dev>
In-Reply-To: <482430.rc2714566725@nixpkgs.nixlore.dev>
References: <482430@nixpkgs.nixlore.dev> <482430.rc2714566725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482430#discussion_r2716221064
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
> @@ -269,6 +274,21 @@ def parser_warn(msg: str) -> None:
> [...]
> +            Action.SWITCH.value,
> +            Action.BOOT.value,
> +            Action.TEST.value,
> +            Action.DRY_ACTIVATE.value,
> +        ):
> +            parser.error(f"--store-path cannot be used with '{args.action}'")
> +        # Disable flake auto-detection since we're using a pre-built store path
> +        args.flake = False

The check is there as well, so this only has an effect if flake == None. The intent was to disable the flake auto-detection.

I changed the code to be a bit more explicit.
