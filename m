From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild-ng: add --diff argument
Date: Wed, 11 Feb 2026 17:33:48 +0000
Message-ID: <489208.rc2794585762@nixpkgs.nixlore.dev>
In-Reply-To: <489208.rc2792716052@nixpkgs.nixlore.dev>
References: <489208@nixpkgs.nixlore.dev> <489208.rc2792716052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489208#discussion_r2794585762
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
> @@ -537,6 +537,18 @@ def get_generation_info(generation: Generation) -> GenerationJson:
> [...]
> +            "nix",
> +            *FLAKE_FLAGS,
> +            "store",
> +            "diff-closures",
> +            "/run/current-system",
> +            path_to_config
> +        ]
> +    )

Since `diff_closures` is a very general function now, what about renaming the parameters to reflect that? ie:
current_config -> closure_a
new_config -> closure_b
