From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild-ng: add --elevate={sudo,run0} and polkit-stdin-agent
Date: Tue, 21 Apr 2026 08:46:39 +0000
Message-ID: <512018.rc3116176773@nixpkgs.nixlore.dev>
In-Reply-To: <512018.patch.0273aad11395@nixpkgs.nixlore.dev>
References: <512018@nixpkgs.nixlore.dev> <512018.patch.0273aad11395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512018#discussion_r3116176773
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
> @@ -245,16 +261,41 @@ def parser_warn(msg: str) -> None:
> [...]
> +            # explicit about it now that there is more than one backend.
> +            parser_warn(
> +                "--ask-elevate-password without --elevate, falling back to "
> +                "--elevate=sudo"
> +            )
> +            args.elevator = from_name("sudo")
> +        case _:
> +            args.elevator = NO_ELEVATOR

Since we already have a `elevate` package please move this code to a helper there.
