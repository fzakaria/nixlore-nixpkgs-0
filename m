From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild-ng: use typed CLI arguments
Date: Fri, 10 Apr 2026 08:40:42 +0000
Message-ID: <508503.rc3063130987@nixpkgs.nixlore.dev>
In-Reply-To: <508503.rc3063061744@nixpkgs.nixlore.dev>
References: <508503@nixpkgs.nixlore.dev> <508503.rc3063061744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508503#discussion_r3063130987
X-GitHub-Login: thiagokokada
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

> Maybe we could add a normalize_args() method and perform those operations there, but on local variables, and return a new instance, thus allowing it to be frozen.

Yes, this looks like a good idea to me. It is a long term plan of mine to remove most logic from `main()` (this is why I recently introduced the `services.py`). It should be mostly about running the code, not actually doing logic.
