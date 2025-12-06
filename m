From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] directfb: drop
Date: Sat, 06 Dec 2025 16:03:20 +0000
Message-ID: <468452.rc2595069918@nixpkgs.nixlore.dev>
In-Reply-To: <468452.patch.6c9bf72f74b5@nixpkgs.nixlore.dev>
References: <468452@nixpkgs.nixlore.dev> <468452.patch.6c9bf72f74b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468452#discussion_r2595069918
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -104832,30 +104832,6 @@ self: {
> [...]
> -      ];
> -      libraryPkgconfigDepends = [ directfb ];
> -      description = "Low level bindings to DirectFB";
> -      license = lib.licenses.bsd3;
> -      badPlatforms = lib.platforms.darwin;
> -    }
> -  ) { inherit (pkgs) directfb; };
> -

You can't remove a haskell package like this from the auto-generated hackage-packages.nix file. It will come back immediately when we run the script the next time.

Instead, try running `maintainers/scripts/haskell/regenerate-hackage-packages.sh --fast` on the same commit where you remove `directfb`. It should then change the package to have `directfb = null`. It will then eventually be marked as broken on haskell-updates automatically.
