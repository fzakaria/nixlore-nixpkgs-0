From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains: split IDEs into separate nix files & reimplement update scripts
Date: Wed, 31 Dec 2025 14:45:57 +0000
Message-ID: <475183.rc2655500006@nixpkgs.nixlore.dev>
In-Reply-To: <475183.rc2655389573@nixpkgs.nixlore.dev>
References: <475183@nixpkgs.nixlore.dev> <475183.rc2655389573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475183#discussion_r2655500006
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

okay that doesn't work, I have to run the treefmt provided by the shell.nix inside nixpkgs itself, so I'll just use your second suggestion.
