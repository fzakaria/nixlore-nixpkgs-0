From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell{,Packages}: use recurseIntoAttrs
Date: Fri, 05 Sep 2025 06:40:55 +0000
Message-ID: <437195.c3257243845@nixpkgs.nixlore.dev>
In-Reply-To: <437195@nixpkgs.nixlore.dev>
References: <437195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437195#issuecomment-3257243845
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You are doing `nix-instantiate -A haskell.packages.native-bignum.recurseForDerivations`. I mean.. if that attribute doesn't exist, that is bound to fail.

It does exist. It's value is an error:
```
$ nix repl -f '<nixpkgs>'
...
nix-repl> haskell.packages.native-bignum
{
  ghc90 = { ... };
  ghc902 = { ... };
  ghc910 = { ... };
  ghc9101 = { ... };
  ghc9102 = { ... };
  ghc912 = { ... };
  ghc9121 = { ... };
  ghc9122 = { ... };
  ghc92 = { ... };
  ghc928 = { ... };
  ghc94 = { ... };
  ghc947 = { ... };
  ghc948 = { ... };
  ghc96 = { ... };
  ghc963 = { ... };
  ghc964 = { ... };
  ghc965 = { ... };
  ghc966 = { ... };
  ghc967 = { ... };
  ghc98 = { ... };
  ghc981 = { ... };
  ghc982 = { ... };
  ghc983 = { ... };
  ghc984 = { ... };
  ghcHEAD = { ... };
  recurseForDerivations = «error: attribute 'recurseForDerivations' missing»;
}
```
