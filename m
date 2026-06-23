From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter: support building grammars to WebAssembly
Date: Tue, 23 Jun 2026 18:59:11 +0000
Message-ID: <534687.c4782496588@nixpkgs.nixlore.dev>
In-Reply-To: <534687@nixpkgs.nixlore.dev>
References: <534687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534687#issuecomment-4782496588
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, naming `pkgsCross` in a derivation is not very good TBH as that means another instance of Nixpkgs is evaluated, in this case the build->wasi32 package set. The ideal situation this would work would be that the end-user would write:
> 
> ```nix
> pkgsCross.wasi32.tree-sitter.tree-sitter-nix
> ```
> 
> and the normal builder is parameterized based upon the stdenv that is used, not needing an option or new builder to work. Then Hydra and co. don't need to eval a new stdenv for the native package set. Then a few things could happen to make this easier:
> 
>     1. Add the tree-sitter package to release-cross so it is built in Hydra
> 
>     2. Add a passthru helper that make it easier `neovim.withWasm()` that name pkgsCross, as evaling on the user's computer isn't that big of a deal.

Hmm that's interesting... I kinda like that.
