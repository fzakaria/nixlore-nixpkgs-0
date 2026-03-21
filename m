From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-{rebuild,install}: use system.nix
Date: Sat, 21 Mar 2026 15:34:14 +0000
Message-ID: <493229.rc2969717512@nixpkgs.nixlore.dev>
In-Reply-To: <493229.rc2969485630@nixpkgs.nixlore.dev>
References: <493229@nixpkgs.nixlore.dev> <493229.rc2969485630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493229#discussion_r2969717512
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
> @@ -271,6 +271,7 @@ def find_file(file: str, nix_flags: Args | None = None) -> Path | None:
>      r = run_wrapper(
>          ["nix-instantiate", "--find-file", file, *dict_to_flags(nix_flags)],
>          stdout=PIPE,
> +        stderr=DEVNULL,

Otherwise you see a
```
error: file 'nixos-system' was not found in the Nix search path (add it using $NIX_PATH or -I)
```
on every `nixos-rebuild` invocation, which is misleading because there was no real error.
