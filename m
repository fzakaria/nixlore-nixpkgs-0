From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wemeet: fix Wayland crash caused by XSetInputFocus
Date: Sat, 08 Nov 2025 08:26:16 +0000
Message-ID: <459399.rc2506415250@nixpkgs.nixlore.dev>
In-Reply-To: <459399.patch.d57d9359eef9@nixpkgs.nixlore.dev>
References: <459399@nixpkgs.nixlore.dev> <459399.patch.d57d9359eef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459399#discussion_r2506415250
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wemeet/package.nix b/pkgs/by-name/we/wemeet/package.nix
> @@ -45,13 +45,13 @@
> [...]
>      src = fetchFromGitHub {
> -      owner = "xuwd1";
> +      owner = "DzmingLi";
>        repo = "wemeet-wayland-screenshare";
> -      rev = "7f338966e162612b09d838512b11af5901414d05";
> -      hash = "sha256-UtPcgEa+9KrF4CblC8D4oClvVJs+a5DWtwH/fD7puVs=";
> +      rev = "29b4d80a8d03b89a8565611050309531ba1d71b6";
> +      hash = "sha256-odMEyysSGury2mxOVJ/cxvU9pPRqptQMGVefgkJeHmY=";

``` bash
$ NIXPKGS_ALLOW_UNFREE=1 nix build --impure .#wemeet
error: hash mismatch in fixed-output derivation '/nix/store/gqbr1c4jvrshqs675r3br8m0sjcsyvl6-source.drv':
         specified: sha256-odMEyysSGury2mxOVJ/cxvU9pPRqptQMGVefgkJeHmY=
            got:    sha256-ZyJV08ORzv5zQNUaPv+OPr1CCydTTuMtcctWQ4MGzgg=
error: Cannot build '/nix/store/mizmjpmhgjbx4kp9y4fv7x1ig04rp40k-wemeet-wayland-screenshare-0-unstable-2025-11-08.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/h84amdfyn3av39gcr7r97ygsmw4acpdc-wemeet-wayland-screenshare-0-unstable-2025-11-08
```

It seems that the hash is wrong.
