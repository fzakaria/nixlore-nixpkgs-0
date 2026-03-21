From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-{rebuild,install}: use system.nix
Date: Sat, 21 Mar 2026 11:37:29 +0000
Message-ID: <493229.rc2969485630@nixpkgs.nixlore.dev>
In-Reply-To: <493229.patch.5c562a3587bb@nixpkgs.nixlore.dev>
References: <493229@nixpkgs.nixlore.dev> <493229.patch.5c562a3587bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493229#discussion_r2969485630
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
> @@ -271,6 +271,7 @@ def find_file(file: str, nix_flags: Args | None = None) -> Path | None:
>      r = run_wrapper(
>          ["nix-instantiate", "--find-file", file, *dict_to_flags(nix_flags)],
>          stdout=PIPE,
> +        stderr=DEVNULL,

Any reason why? I generally leave the `stderr` open on purpose to not hide errors from `nix`.
