From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains: split IDEs into separate nix files & reimplement update scripts
Date: Wed, 31 Dec 2025 13:24:35 +0000
Message-ID: <475183.rc2655399437@nixpkgs.nixlore.dev>
In-Reply-To: <475183.patch.bd6f98bad956@nixpkgs.nixlore.dev>
References: <475183@nixpkgs.nixlore.dev> <475183.patch.bd6f98bad956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475183#discussion_r2655399437
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/readme.md b/pkgs/applications/editors/jetbrains/readme.md
> @@ -35,31 +35,28 @@ fetchurl {
> [...]
> -   - Do a test build
> -   - If it succeeds, make a commit
> -   - make a PR/merge
> -   - If it fails, ping/message GenericNerdyUsername or the nixpkgs Jetbrains maintainer team
> +## How to update IDEs:
> + - Run `./updater/main.py`, this will update binary and source IDEs. After this you can commit them
> +   - See `./updater/main.py --help` for additional flags.
> +   - The IDEs have `passthru.updateScript` set up to run `./updater/main.py`. The script then uses the `UPDATE_NIX_*`

This feels like it's referencing https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#how-are-update-scripts-executed, however I don't see those env vars being used in the script. Typically, most update scripts will at least respect `UPDATE_NIX_ATTR_PATH`.

EDIT: Ah, I see `UPDATE_NIX_OLD_VERSION` and `UPDATE_NIX_PNAME` are used.
