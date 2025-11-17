From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] cataclysmDDA: Add generic fix-point builder, add bright-nights & the-last-generation, clean-up
Date: Mon, 17 Nov 2025 17:33:37 +0000
Message-ID: <461699.rc2534962887@nixpkgs.nixlore.dev>
In-Reply-To: <461699.patch.42205b8a731b@nixpkgs.nixlore.dev>
References: <461699@nixpkgs.nixlore.dev> <461699.patch.42205b8a731b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461699#discussion_r2534962887
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -377,6 +377,9 @@ mapAliases {
>    cargo-espflash = throw "'cargo-espflash' has been renamed to/replaced by 'espflash'"; # Converted to throw 2025-10-27
>    cargonode = throw "'cargonode' has been removed due to lack of upstream maintenance"; # Added 2025-06-18
>    cask = throw "'cask' has been renamed to/replaced by 'emacs.pkgs.cask'"; # Converted to throw 2025-10-27
> +  cataclysm-dda = warnAlias "'cataclysm-dda' should be access via 'cataclysm.darkDaysAhead.tiles'" cataclysm.darkDaysAhead.tiles; # Added 2025-11-13
> +  cataclysm-dda-git = warnAlias "'cataclysm-dda-git' should be accessed via 'cataclysm.darkDaysAheadUnstable.tiles'" cataclysm.darkDaysAheadUnstable.tiles; # Added 2025-11-13

These are double aliases:

```
trace: evaluation warning: 'cataclysm-dda' should be access via 'cataclysm.darkDaysAhead.tiles'
trace: evaluation warning: 'cataclysm.darkDaysAhead.tiles' is now accessed with the helper 'cataclysm.darkDaysAhead.withTiles'
```

```
trace: evaluation warning: 'cataclysm-dda-git' should be accessed via 'cataclysm.darkDaysAheadUnstable.tiles'
trace: evaluation warning: 'cataclysm.darkDaysAheadUnstable.tiles' is now accessed with the helper 'cataclysm.darkDaysAheadUnstable.withTiles'
```
