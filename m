From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild-ng: use typed CLI arguments
Date: Tue, 14 Apr 2026 10:37:23 +0000
Message-ID: <508503.rc3078833944@nixpkgs.nixlore.dev>
In-Reply-To: <508503.rc3072018916@nixpkgs.nixlore.dev>
References: <508503@nixpkgs.nixlore.dev> <508503.rc3072018916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508503#discussion_r3078833944
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
> @@ -196,6 +196,46 @@ def from_parsed_args_groups(cls, args_groups: dict[str, Namespace]) -> Self:
> [...]
> +    file: str | None
> +    attr: str | None
> +    flake: str | bool | None
> +    install_bootloader: bool
> +    profile_name: str
> +    specialisation: str | None
> +    rollback: bool
> +    store_path: str | None

> We could, though, have a field __validators__ which would be a list of functions to further validate the arguments. Personally, I think it's easier to wrap my head around that. What do you think?

I think that works for this PR. I eventually want to move to something more declarative, but you're right that this probably needs more thinking and design. So having a `__validators__` field (and some way to register new validators) works for now, we can expand later once we have a better design for annotating the fields.
