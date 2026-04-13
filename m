From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild-ng: use typed CLI arguments
Date: Mon, 13 Apr 2026 17:56:37 +0000
Message-ID: <508503.rc3074845272@nixpkgs.nixlore.dev>
In-Reply-To: <508503.rc3072018916@nixpkgs.nixlore.dev>
References: <508503@nixpkgs.nixlore.dev> <508503.rc3072018916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508503#discussion_r3074845272
X-GitHub-Login: limwa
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

I like the idea, but I have a question which is: does it make sense for us to put a validator in a type of a field when the validator doesn't have any explicit relation to the field? What I mean is that `store_path_validator` receives the full arguments and parser, and so is not really specific to `store_path`. Furthermore, if we put the same validator on any other field, the same errors would appear, further confirming the idea that this validator is not really specific to `store_path` itself.

We could, though, have a field `__validators__` which would be a list of functions to further validate the arguments. Personally, I think it's easier to wrap my head around that. What do you think?
