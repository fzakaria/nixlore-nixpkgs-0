From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] cataclysmDDA: Add generic fix-point builder, add bright-nights & the-last-generation, clean-up
Date: Wed, 25 Mar 2026 15:01:43 +0000
Message-ID: <461699.rc2988857603@nixpkgs.nixlore.dev>
In-Reply-To: <461699.patch.67e8d5401327@nixpkgs.nixlore.dev>
References: <461699@nixpkgs.nixlore.dev> <461699.patch.67e8d5401327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461699#discussion_r2988857603
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cataclysm-dda/default.nix b/pkgs/games/cataclysm-dda/default.nix
> @@ -1,41 +1,49 @@
> [...]
> +
> +    # Forks
> +    bright-nights = callPackage ./bn { };
> +    the-last-generation = callPackage ./tlg { };
> +
> +    # Utilities
> +    mkCataclysm = callPackage ./mkCataclysm.nix { };
> +    wrapCDDA = _: throw "'cataclysm.wrapCDDA' should be accessed via 'cataclysm.$GAME.withMods'";

```suggestion
    wrapCDDA = _: throw "'cataclysmPackages.wrapCDDA' has been moved to 'cataclysmPackages.<variant>.withMods'";
```
