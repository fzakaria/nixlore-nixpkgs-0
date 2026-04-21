From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild-ng: add --elevate={sudo,run0} and polkit-stdin-agent
Date: Tue, 21 Apr 2026 09:40:23 +0000
Message-ID: <512018.rc3116487593@nixpkgs.nixlore.dev>
In-Reply-To: <512018.rc3116180907@nixpkgs.nixlore.dev>
References: <512018@nixpkgs.nixlore.dev> <512018.rc3116180907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512018#discussion_r3116487593
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
> @@ -337,8 +378,15 @@ def execute(argv: list[str]) -> None:
> [...]
> +    build_host = Remote.from_arg(args.build_host, validate_opts=False)
> +    if args.ask_elevate_password:
> +        try:
> +            host = target_host.host if target_host else "localhost"
> +            password = getpass.getpass(f"[{args.elevator.name}] password for {host}: ")
> +            args.elevator = args.elevator.with_password(password)
> +        except ElevateError as ex:
> +            sys.exit(f"error: {ex}")

I moved it into the `elevate` module.

I think it makes sense to have all auth stuff there and to keep the Remote class focused on the actual remote SSH stuff only.
