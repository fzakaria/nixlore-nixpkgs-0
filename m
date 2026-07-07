From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild-ng: prevent Man from opening in some cases
Date: Tue, 07 Jul 2026 14:34:07 +0000
Message-ID: <539282.rc3537306826@nixpkgs.nixlore.dev>
In-Reply-To: <539282.patch.172e2f3a36bb@nixpkgs.nixlore.dev>
References: <539282@nixpkgs.nixlore.dev> <539282.patch.172e2f3a36bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539282#discussion_r3537306826
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
> @@ -240,14 +240,20 @@ def parse_args(
> [...]
>              parser.print_help()
>              parser.exit()
>  
> +    if args.action is None and len(sys.argv) > 1:
> +      parser.error(f"No valid subcommand (Eg: nixos-rebuild switch). Type {parser.prog} --help for more information")
> +
> +    if args.action is None:
> +      parser.error(f"No valid args or subcommands. Type {parser.prog} --help for more information")

```suggestion
      parser.error(f"No valid arguments or subcommands. Type {parser.prog} --help for more information")
```
