From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcWithPackages: throw on non-derivation inputs
Date: Tue, 16 Jun 2026 14:55:23 +0000
Message-ID: <515252.c4720144330@nixpkgs.nixlore.dev>
In-Reply-To: <515252@nixpkgs.nixlore.dev>
References: <515252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515252#issuecomment-4720144330
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked it with my problem from the issue description in #30304:

```sh
nix-build --no-out-link --expr 'with import ./. {}; with import ./pkgs/development/haskell-modules/lib/default.nix { inherit pkgs lib; }; haskellPackages.ghcWithPackages (pkgs: with pkgs; [ dontCheck consul-haskell ])'
```

Before:

```
error:
       … while calling a functor (an attribute set with a '__functor' attribute)
         at «string»:1:107:
            1| with import ./. {}; with import ./pkgs/development/haskell-modules/lib/default.nix { inherit pkgs lib; }; haskellPackages.ghcWithPackages (pkgs: with pkgs; [ dontCheck consul-haskell ])
             |                                                                                                           ^

       … while evaluating a branch condition
         at /root/src/nixpkgs/pkgs/development/haskell-modules/with-packages-wrapper.nix:82:1:
           81|
           82| if paths == [ ] && !useLLVM then
             | ^
           83|   ghc

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: expected a set but found a function: «lambda overrideCabal @ /root/src/nixpkgs/pkgs/development/haskell-modules/lib/compose.nix:40:8»
```

After:

```
error:
       … while calling a functor (an attribute set with a '__functor' attribute)
         at «string»:1:107:
            1| with import ./. {}; with import ./pkgs/development/haskell-modules/lib/default.nix { inherit pkgs lib; }; haskellPackages.ghcWithPackages (pkgs: with pkgs; [ dontCheck consul-haskell ])
             |                                                                                                           ^

       … while evaluating a branch condition
         at /root/src/nixpkgs/pkgs/development/haskell-modules/with-packages-wrapper.nix:99:1:
           98|
           99| if paths == [ ] && !useLLVM then
             | ^
          100|   ghc

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: ghcWithPackages: expected a derivation, got a lambda.
       A common cause is missing parentheses around an override, e.g.
         (hp: [ dontCheck hp.foo ])
       should be written as
         (hp: [ (dontCheck hp.foo) ]).
```

So while the original, more severe issue from #30304 is gone that was

> it builds the package with tests, ignoring `dontCheck`).

the new error message is still very helpful.

Good to merge after https://github.com/NixOS/nixpkgs/pull/515252#pullrequestreview-4507516448 is done.
