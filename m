From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild-ng: use typed CLI arguments
Date: Fri, 10 Apr 2026 08:34:26 +0000
Message-ID: <508503.rc3063101735@nixpkgs.nixlore.dev>
In-Reply-To: <508503.rc3063061744@nixpkgs.nixlore.dev>
References: <508503@nixpkgs.nixlore.dev> <508503.rc3063061744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508503#discussion_r3063101735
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

> Any reason we can't frozen this dataclass?

The reason is mainly because in the main() method, we do stuff like:

```py
if args.ask_sudo_password:
    args.sudo = True
```

Which doesn't work if the dataclass is frozen. I didn't want to make the diff bigger, and that's why I didn't make it frozen. 

Maybe we could add a normalize_args() method and perform those operations there, but on local variables, and return a new instance, thus allowing it to be frozen.

What do you think?
