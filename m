From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kiwix-serve: init module
Date: Wed, 04 Mar 2026 21:41:09 +0000
Message-ID: <496047.c4000475914@nixpkgs.nixlore.dev>
In-Reply-To: <496047@nixpkgs.nixlore.dev>
References: <496047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496047#issuecomment-4000475914
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In my own config, I take a different approach and generate a `library.xml` file. This lets me:
> 
> 1. Declare my ZIMs and where to get them.
> 2. Give my ZIMs specific names.

Hm, I do like the idea of being able to manage ZIMs more declaratively like that, but it seems like it could be an issue if a user wants to pass in a path to somewhere on disk without copying it to the Nix store (e.g. if someone externally downloaded `wikipedia_en_all_maxi_2026-02.zim` and doesn't want to copy a 100GB+ file to the store).

What about keeping the existing `zimPaths` and `libraryPath` options (for users who maybe only have a handful of files, or users who have defined their library outside of Nix), but also adding a `library` option similar to what you have that instead generates the `library.xml` as part of the service (like in `ExecStartPre` or something)? That way the `library.xml` can still be dynamically generated with custom names for the ZIM files, but can also point to paths outside the store.

Then it would also be possible to mix declarative ZIM files from the Nix store with large files on disk, e.g.:

```nix
{
  library = {
    wikipedia = "/data/wikipedia_en_all_maxi_2026-02.zim";
    nix = pkgs.fetchurl {
      url = "https://download.kiwix.org/zim/devdocs/devdocs_en_nix_2026-01.zim";
      hash = "sha256-QxB9qDKSzzEU8t4droI08BXdYn+HMVkgiJMO3SoGTqM=";
    };
  };
}
```
