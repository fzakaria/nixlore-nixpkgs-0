From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains: split IDEs into separate nix files & reimplement update scripts
Date: Wed, 31 Dec 2025 13:09:57 +0000
Message-ID: <475183.rc2655381900@nixpkgs.nixlore.dev>
In-Reply-To: <475183.patch.55ca18efc6ef@nixpkgs.nixlore.dev>
References: <475183@nixpkgs.nixlore.dev> <475183.patch.55ca18efc6ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475183#discussion_r2655381900
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src_maven.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src_maven.py
> @@ -0,0 +1,114 @@
> [...]
> +            [
> +                "nix",
> +                "--extra-experimental-features",
> +                "nix-command",
> +                "build",
> +                "--out-link",
> +                root_path,
> +                f".#jetbrains.{ide.name}.src.src",

Why use the experimental nix-command here? Also, I believe the `.#` flakeref requires the `flakes` experimental feature too.

Also, using `nix build` creates an unnecessary copy-to-store of the current nixpkgs worktree.

It could instead be:

```suggestion
                "nix-build",
                "--out-link",
                root_path,
                "--attr",
                f"jetbrains.{ide.name}.src.src",
```

Which is simpler and avoid copying nixpkgs into the nix-store.
