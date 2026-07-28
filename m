From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: flake repl: resolve flake url with `nix flake metadata`
Date: Tue, 28 Jul 2026 22:00:39 +0000
Message-ID: <546840.rc3669483721@nixpkgs.nixlore.dev>
In-Reply-To: <546840.patch.f914a7e33e5c@nixpkgs.nixlore.dev>
References: <546840@nixpkgs.nixlore.dev> <546840.patch.f914a7e33e5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546840#discussion_r3669483721
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
> @@ -577,11 +577,27 @@ def repl(build_attr: BuildAttr, nix_flags: Args | None = None) -> None:
> [...]
> +            "flake",
> +            "metadata",
> +            "--json",
> +            flake_path,
> +            *dict_to_flags(flake_flags),
> +        ],
> +        stdout=PIPE,
> +    )

Extract this part on its own helper (e.g., `get_flake_metadata`).
