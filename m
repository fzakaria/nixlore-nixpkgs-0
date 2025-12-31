From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains: split IDEs into separate nix files & reimplement update scripts
Date: Wed, 31 Dec 2025 14:40:20 +0000
Message-ID: <475183.rc2655492842@nixpkgs.nixlore.dev>
In-Reply-To: <475183.rc2655389573@nixpkgs.nixlore.dev>
References: <475183@nixpkgs.nixlore.dev> <475183.rc2655389573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475183#discussion_r2655492842
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/util.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/util.py
> @@ -0,0 +1,67 @@
> [...]
> +            raise Exception(
> +                f"Either start or end marker for `{name}` block missing in `{file}`"
> +            )
> +
> +    with open(file, "w") as f:
> +        f.writelines(lines)
> +
> +    run_command(["nixfmt", file])

Unfortunately, that won't work. `nix-shell -p` uses the `<nixpkgs>` available on the `NIX_PATH`, while treefmt is only available within _this_ repo's dev shell.

The only way to do that would be to have _two_ shebang lines:
```
#! nix-shell -p a b c
#! nix-shell ../../../.
```
(Corrected for the right relative path)
