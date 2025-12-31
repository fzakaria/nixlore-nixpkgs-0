From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains: split IDEs into separate nix files & reimplement update scripts
Date: Wed, 31 Dec 2025 14:17:14 +0000
Message-ID: <475183.rc2655464676@nixpkgs.nixlore.dev>
In-Reply-To: <475183.rc2655389573@nixpkgs.nixlore.dev>
References: <475183@nixpkgs.nixlore.dev> <475183.rc2655389573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475183#discussion_r2655464676
X-GitHub-Login: theCapypara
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

The script's entrypoint uses nix-shell for the shebang, so I'll just add treefmt there.
