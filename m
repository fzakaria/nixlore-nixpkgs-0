From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] cataclysmDDA: Add generic fix-point builder, add bright-nights & the-last-generation, clean-up
Date: Wed, 25 Mar 2026 15:00:07 +0000
Message-ID: <461699.rc2988845773@nixpkgs.nixlore.dev>
In-Reply-To: <461699.patch.67e8d5401327@nixpkgs.nixlore.dev>
References: <461699@nixpkgs.nixlore.dev> <461699.patch.67e8d5401327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461699#discussion_r2988845773
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cataclysm-dda/default.nix b/pkgs/games/cataclysm-dda/default.nix
> @@ -1,41 +1,49 @@
> [...]
> +      });
> +
> +    dark-days-ahead-unstable =
> +      (callPackage ./dda/git.nix { })
> +      // (lib.optionalAttrs config.allowAliases {
> +        tiles = lib.warnOnInstantiate "'cataclysm.dark-days-ahead-unstable.tiles' is now accessed with the helper 'cataclysm.dark-days-ahead-unstable.withTiles'" self.dark-days-ahead-unstable.withTiles;
> +        curses = lib.warnOnInstantiate "'cataclysm.dark-days-ahead-unstable.curses ' is now named 'cataclysm.dark-days-ahead-unstable'" self.dark-days-ahead-unstable;
> +      });

```suggestion
    dark-days-ahead =
      (callPackage ./dda/stable.nix { })
      // (lib.optionalAttrs config.allowAliases {
        tiles = lib.warnOnInstantiate "'cataclysmPackages.dark-days-ahead.tiles' is now accessed with the helper 'cataclysmPackages.dark-days-ahead.withTiles'" self.dark-days-ahead.withTiles;
        curses = lib.warnOnInstantiate "'cataclysmPackages.dark-days-ahead.curses ' is now named 'cataclysmPackages.dark-days-ahead'" self.dark-days-ahead;
      });

    dark-days-ahead-unstable =
      (callPackage ./dda/git.nix { })
      // (lib.optionalAttrs config.allowAliases {
        tiles = lib.warnOnInstantiate "'cataclysmPackages.dark-days-ahead-unstable.tiles' is now accessed with the helper 'cataclysmPackages.dark-days-ahead-unstable.withTiles'" self.dark-days-ahead-unstable.withTiles;
        curses = lib.warnOnInstantiate "'cataclysmPackages.dark-days-ahead-unstable.curses ' is now named 'cataclysmPackages.dark-days-ahead-unstable'" self.dark-days-ahead-unstable;
      });
```
