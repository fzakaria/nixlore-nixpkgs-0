From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild-ng: use typed CLI arguments
Date: Sun, 12 Apr 2026 19:56:27 +0000
Message-ID: <508503.rc3070091396@nixpkgs.nixlore.dev>
In-Reply-To: <508503.rc3063061744@nixpkgs.nixlore.dev>
References: <508503@nixpkgs.nixlore.dev> <508503.rc3063061744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508503#discussion_r3070091396
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
> @@ -196,6 +196,46 @@ def from_parsed_args_groups(cls, args_groups: dict[str, Namespace]) -> Self:
>          )
>  
>  
> +@dataclass
> +class NixOsRebuildArgs:

I ended up adding the logic to the `parse_args` function, because it was the place that made the most sense in terms of the current structure. If you want me to move it somewhere else, let me know!

EDIT: And NixOSRebuildArgs is now frozen
