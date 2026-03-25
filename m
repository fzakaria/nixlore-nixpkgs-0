From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] cataclysmDDA: Add generic fix-point builder, add bright-nights & the-last-generation, clean-up
Date: Wed, 25 Mar 2026 14:56:48 +0000
Message-ID: <461699.rc2988819374@nixpkgs.nixlore.dev>
In-Reply-To: <461699.patch.82186437b677@nixpkgs.nixlore.dev>
References: <461699@nixpkgs.nixlore.dev> <461699.patch.82186437b677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461699#discussion_r2988819374
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cataclysm-dda/pkgs/default.nix b/pkgs/games/cataclysm-dda/pkgs/default.nix
> @@ -1,34 +1,46 @@
> [...]
> +    soundPacks = { };
>  
> -lib.makeExtensible (_: pkgs')
> +    tileSets = {
> +      undead-people = callPackage ./tilesets/UndeadPeople { };
> +    }
> +    // lib.optionalAttrs config.allowAliases {
> +      UndeadPeople = lib.warnOnInstantiate "'cataclysm.pkgs.tileSets.UndeadPeople' has been renamed to 'cataclysm.pkgs.tileSets.undead-people'" self.tileSets.undead-people;

```suggestion
      UndeadPeople = lib.warnOnInstantiate "'cataclysmPackages.pkgs.tileSets.UndeadPeople' has been renamed to 'cataclysmPackages.pkgs.tileSets.undead-people'" self.tileSets.undead-people;
```
