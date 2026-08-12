From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pumpkin: init at 0-unstable-2026-07-25; nixos/pumpkin: init module
Date: Wed, 12 Aug 2026 17:24:08 +0000
Message-ID: <545183.rc3768722265@nixpkgs.nixlore.dev>
In-Reply-To: <545183.patch.28bcf71a2c92@nixpkgs.nixlore.dev>
References: <545183@nixpkgs.nixlore.dev> <545183.patch.28bcf71a2c92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545183#discussion_r3768722265
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/pumpkin.nix b/nixos/modules/services/games/pumpkin.nix
> @@ -0,0 +1,908 @@
> [...]
> +    baseDir = lib.mkOption {
> +      type = lib.types.str;
> +      default = "pumpkin";
> +      description = ''
> +        Name of the state directory, relative to `/var/lib`. Passed to
> +        systemd's `StateDirectory`.
> +      '';
> +      example = "minecraft/pumpkin";

Default should the the whole of `/var/lib/pumpkin`
```
        StateDirectory = baseNameOf cfg.dataDir;
        WorkingDirectory = cfg.dataDir;
```

nixos/modules/services/games/archisteamfarm.nix has a comprehensive example

`dataDir` seems to be the more common name too (although not fully consistent)
