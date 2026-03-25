From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] cataclysmDDA: Add generic fix-point builder, add bright-nights & the-last-generation, clean-up
Date: Wed, 25 Mar 2026 15:02:45 +0000
Message-ID: <461699.rc2988864961@nixpkgs.nixlore.dev>
In-Reply-To: <461699.patch.67e8d5401327@nixpkgs.nixlore.dev>
References: <461699@nixpkgs.nixlore.dev> <461699.patch.67e8d5401327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461699#discussion_r2988864961
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cataclysm-dda/default.nix b/pkgs/games/cataclysm-dda/default.nix
> @@ -1,41 +1,49 @@
> [...]
> +    buildMod = lib.warn "'cataclysm.buildMod' has been moved to 'cataclysm.pkgs.buildMod'" self.pkgs.buildMod;
> +    buildSoundPack = lib.warn "'cataclysm.buildSoundPack' has been moved to 'cataclysm.pkgs.buildSoundPack'" self.pkgs.buildSoundPack;
> +    buildTileSet = lib.warn "'cataclysm.buildTileSet' has been moved to 'cataclysm.pkgs.buildTileSet'" self.pkgs.buildTileSet;
> +    stable = lib.mapAttrs (
> +      _: lib.warn "'cataclysm.stable' has been renamed to 'cataclysm.dark-days-ahead'"
> +    ) self.dark-days-ahead;
> +    git = lib.mapAttrs (
> +      _: lib.warn "'cataclysm.git' has been renamed to 'cataclysm.dark-days-ahead-unstable'"

```suggestion
    buildMod = lib.warn "'cataclysmPackages.buildMod' has been moved to 'cataclysmPackages.pkgs.buildMod'" self.pkgs.buildMod;
    buildSoundPack = lib.warn "'cataclysmPackages.buildSoundPack' has been moved to 'cataclysmPackages.pkgs.buildSoundPack'" self.pkgs.buildSoundPack;
    buildTileSet = lib.warn "'cataclysmPackages.buildTileSet' has been moved to 'cataclysmPackages.pkgs.buildTileSet'" self.pkgs.buildTileSet;
    stable = lib.mapAttrs (
      _: lib.warn "'cataclysmPackages.stable' has been renamed to 'cataclysmPackages.dark-days-ahead'"
    ) self.dark-days-ahead;
    git = lib.mapAttrs (
      _: lib.warn "'cataclysmPackages.git' has been renamed to 'cataclysmPackages.dark-days-ahead-unstable'"
```
