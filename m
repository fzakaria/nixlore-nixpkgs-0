From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cabal-gild: add top-level attribute, add tfausak as maintainer
Date: Thu, 12 Nov 2026 09:01:11 +0000
Message-ID: <579257.c6819318069@nixpkgs.nixlore.dev>
In-Reply-To: <579257@nixpkgs.nixlore.dev>
References: <579257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579257#issuecomment-6819318069
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `regenerate-hackage-packages.sh` on your PR, it had no changes in the places you edited:

```
❯ git diff

pkgs/development/haskell-modules/hackage-packages.nix
──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────

───────────────┐
18025: self: { │
───────────────┘
      description = "HFuse is a binding for the Linux FUSE library";
      license = lib.licenses.bsd3;
      platforms = lib.platforms.linux;
      hydraPlatforms = lib.platforms.none;
      broken = true;
    }
  ) { inherit (pkgs) fuse; };

────────────────┐
432844: self: { │
────────────────┘
      )
      {
        c10 = null;
        torch = null;
        inherit (pkgs) torch;
        torch_cpu = null;
      };


────────────────┐
446861: self: { │
────────────────┘
    {
      mkDerivation,
      base,
      lua5_4,
      lua,
      tasty,
      tasty-hunit,
    }:

────────────────┐
446874: self: { │
────────────────┘
        "-f-use-pkgconfig"
      ];
      libraryHaskellDepends = [ base ];
      librarySystemDepends = [ lua5_4 ];
      librarySystemDepends = [ lua ];
      testHaskellDepends = [
        base
        tasty

────────────────┐
446883: self: { │
────────────────┘
      description = "Lua, an embeddable scripting language";
      license = lib.meta.getLicenseFromSpdxId "MIT";
    }
  ) { inherit (pkgs) lua5_4; };
  ) { lua = null; };

  lua-arbitrary = callPackage (
    {

```
