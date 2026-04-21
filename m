From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild-ng: add --elevate={sudo,run0} and polkit-stdin-agent
Date: Tue, 21 Apr 2026 08:44:03 +0000
Message-ID: <512018.rc3116161661@nixpkgs.nixlore.dev>
In-Reply-To: <512018.patch.0273aad11395@nixpkgs.nixlore.dev>
References: <512018@nixpkgs.nixlore.dev> <512018.patch.0273aad11395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512018#discussion_r3116161661
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
> @@ -245,16 +261,41 @@ def parser_warn(msg: str) -> None:
> [...]
> -        args.sudo = True
> +        parser_warn(
> +            "--ask-sudo-password is deprecated, use --ask-elevate-password instead"
> +        )
> +        args.ask_elevate_password = True
> +
> +    if args.sudo:
> +        parser_warn("--sudo is deprecated, use --elevate=sudo instead")

I am not too sure about deprecating those 2 flags to be honest. The reason I deprecated so many flags in `nixos-rebuild` was because:

- They either do something that is not supported anymore (e.g., `--build-nix`)
- Or their name was not clear what they do (e.g., `--fast`)

This is not the case of either of those 2 flags. They do exactly what they're saying, so I am pending more to converting them to silent aliases.
