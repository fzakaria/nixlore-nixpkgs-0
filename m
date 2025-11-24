From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] haskellPackages: stackage LTS 24.16 -> LTS 24.19
Date: Mon, 24 Nov 2025 14:27:48 +0000
Message-ID: <460624.c3571067357@nixpkgs.nixlore.dev>
In-Reply-To: <460624@nixpkgs.nixlore.dev>
References: <460624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460624#issuecomment-3571067357
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything for this branch except the [`haskell.packages.ghc984.haskell-language-server` failure](https://hydra.nixos.org/build/314122209/nixlog/1) has fixes merged or in PRs already. The latter fails with:

```
Warning:
    This package indirectly depends on multiple versions of the same package. This is very likely to cause a compile failure.
      package stylish-haskell (stylish-haskell-0.14.6.0-4VhMq1uGahLJ7qA3wPHBy9) requires regex-tdfa-1.3.2.5-7dkScWcVpzn3V2HwE9STa9
      package hls-plugin-api (hls-plugin-api-2.12.0.0-5wixVw5qXZp1kc03B11Qwa) requires regex-tdfa-1.3.2.5-7dkScWcVpzn3V2HwE9STa9
      package ghcide (ghcide-2.12.0.0-CcuavIhfkAeJYLOeGg22WJ) requires regex-tdfa-1.3.2.5-7dkScWcVpzn3V2HwE9STa9
      package haskell-language-server (haskell-language-server-2.12.0.0) requires regex-tdfa-1.3.2.5-EDTc5eeC5AT3KJl322Zytc
      package haskell-language-server (haskell-language-server-2.12.0.0) requires regex-tdfa-1.3.2.5-EDTc5eeC5AT3KJl322Zytc
      package haskell-language-server (haskell-language-server-2.12.0.0) requires regex-tdfa-1.3.2.5-EDTc5eeC5AT3KJl322Zytc
      package haskell-language-server (haskell-language-server-2.12.0.0) requires regex-tdfa-1.3.2.5-EDTc5eeC5AT3KJl322Zytc
      package haskell-language-server (haskell-language-server-2.12.0.0) requires regex-tdfa-1.3.2.5-EDTc5eeC5AT3KJl322Zytc
      package haskell-language-server (haskell-language-server-2.12.0.0) requires regex-tdfa-1.3.2.5-EDTc5eeC5AT3KJl322Zytc
```

Of course, this fails only in hydra again, not locally for me.

`nix-diff` has this to say:

```
- /nix/store/v38ps9bf4w9489isagi2mz4dc2gf32jj-regex-tdfa-1.3.2.5.drv:{out}
+ /nix/store/dybfjbsig2limjcpbda48gv7wfga3bfj-regex-tdfa-1.3.2.5.drv:{out}
• The input derivation named `doctest-parallel-0.4` differs
  - /nix/store/z9qw7bhik77pw8kqlvavm7w59mzfi5wh-doctest-parallel-0.4.drv:{out}
  + /nix/store/azkbq5nb2080qlkbzva1ylj0cqip5hvg-doctest-parallel-0.4.drv:{out}
  • The set of input derivation names do not match:
      - Cabal-3.10.3.0
      + Cabal-3.14.2.0
  • The input derivation named `ghc-exactprint-1.8.0.0` differs
    - /nix/store/sp984kn6n561j0kg1laac2bypkg65q4v-ghc-exactprint-1.8.0.0.drv:{out}
    + /nix/store/kxg8vn6811qsmnhi08zc3ixv9nw6h86l-ghc-exactprint-1.8.0.0.drv:{out}
    • The set of input derivation names do not match:
        - Cabal-syntax-3.10.3.0
        + Cabal-syntax-3.14.2.0
```

I didn't go further, yet.
