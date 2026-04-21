From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild-ng: add --elevate={sudo,run0} and polkit-stdin-agent
Date: Tue, 21 Apr 2026 09:39:25 +0000
Message-ID: <512018.rc3116482174@nixpkgs.nixlore.dev>
In-Reply-To: <512018.rc3116161661@nixpkgs.nixlore.dev>
References: <512018@nixpkgs.nixlore.dev> <512018.rc3116161661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512018#discussion_r3116482174
X-GitHub-Login: r-vdp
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

Makes sense, done!
