From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: fix pkgsStatic on aarch64-darwin
Date: Wed, 28 Jan 2026 17:16:21 +0000
Message-ID: <484571.c3812677298@nixpkgs.nixlore.dev>
In-Reply-To: <484571@nixpkgs.nixlore.dev>
References: <484571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484571#issuecomment-3812677298
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We might need more of these to build other packages than just hello, but we can do that later.

A *lot* of packages build with this change, including ones needing template-haskell.
Though some hit `Failed to load dynamic interface file for <import>`.
For instance, `language-nix`
```
[1 of 4] Compiling Language.Nix.Identifier ( src/Language/Nix/Identifier.hs, dist/build/Language/Nix/Identifier.o, dist/build/Language/Nix/Identifier.dyn_o )
src/Language/Nix/Identifier.hs:20:1: error: [GHC-47808]
    Failed to load dynamic interface file for Control.Lens:
```
Haven't noticed any other failures specific to "static cross" yet, but I'll wait for your local fixes until I poke around these parts again.
FYI building `haskell-language-server` is a pretty decent stress test as it has ~250 deps
