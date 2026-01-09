From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixfmt:_1.1.0_=E2=86=92_1.2.0?=
Date: Fri, 09 Jan 2026 11:01:23 +0000
Message-ID: <478361.rc2675757701@nixpkgs.nixlore.dev>
In-Reply-To: <478361.patch.9739a232e562@nixpkgs.nixlore.dev>
References: <478361@nixpkgs.nixlore.dev> <478361.patch.9739a232e562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478361#discussion_r2675757701
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixfmt/update.sh b/pkgs/by-name/ni/nixfmt/update.sh
> @@ -22,6 +22,7 @@ EOF
>  
>  cabal2nix --jailbreak \
>    "https://github.com/nixos/nixfmt/archive/${release_tag}.tar.gz" \
> +  | nixfmt \

Update scripts should avoid manually running specific formatters.

1. The formatter may be a different version to that used by the ci-pinned Nixpkgs
2. Our treefmt config may specify config options for the formatter
3. Other formatters may be relevant to the file, too (e.g. nixf-diagnose)

By using `nix-shell -p`, we are installing whichever `nixfmt` happens to be available on the `NIX_PATH`'s `<nixpkgs>`.

Instead, we should encourage using patterns like `nix-shell --run "treefmt $file"`.

This does require finding or `cd`ing into the nixpkgs root (so the correct shell is used), although many update scripts already to this (or assume they are run from the project root).

Some related discussion in https://github.com/NixOS/nixpkgs/issues/425551 and https://github.com/NixOS/nixpkgs/pull/425068#discussion_r2205316498
