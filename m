From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.compiler.ghc{8107{,Binary},928}: drop
Date: Sun, 07 Sep 2025 15:26:40 +0000
Message-ID: <440794.rc2328729610@nixpkgs.nixlore.dev>
In-Reply-To: <440794.rc2328601543@nixpkgs.nixlore.dev>
References: <440794@nixpkgs.nixlore.dev> <440794.rc2328601543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440794#discussion_r2328729610
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
> @@ -591,12 +581,6 @@ let
>        language-nix = released;
>        nix-paths = released;
>        titlecase = released;
> -      ghc-api-compat = [
> -        compilerNames.ghc8107
> -      ];

Why does that script want to build Nix 2.28…

Worked around with `nixpkgs=flake:nixpkgs/nixpkgs-unstable`; I guess you don’t want to use the CI pin because `haskell-updates` can bump the relevant tooling?

But then:

```
shion:~/Developer/nixpkgs  1  (no description set)
❭ maintainers/scripts/haskell/regenerate-hackage-packages.sh --fast
fetching path input 'path:/nix/store/ngghfaknb50axlvdnxclr6mwgkp9ym3b-source'
Obtaining Hackage data …
Generating compiler configuration …
Running hackage2nix to regenerate pkgs/development/haskell-modules/hackage-packages.nix …
hackage2nix: user error (cannot parse cabal file /nix/store/xk82157yf0986i80f19wvmwjq45jvgvf-unpacked-cabal-hashes/pty-mcp-server/0.0.5.0/pty-mcp-server.cabal)
hackage2nix: user error (cannot parse cabal file /nix/store/xk82157yf0986i80f19wvmwjq45jvgvf-unpacked-cabal-hashes/pms-ui-response/0.0.4.0/pms-ui-response.cabal)
hackage2nix: user error (cannot parse cabal file /nix/store/xk82157yf0986i80f19wvmwjq45jvgvf-unpacked-cabal-hashes/pms-ui-request/0.0.4.0/pms-ui-request.cabal)
hackage2nix: user error (cannot parse cabal file /nix/store/xk82157yf0986i80f19wvmwjq45jvgvf-unpacked-cabal-hashes/pms-ui-notification/0.0.3.0/pms-ui-notification.cabal)
hackage2nix: user error (cannot parse cabal file /nix/store/xk82157yf0986i80f19wvmwjq45jvgvf-unpacked-cabal-hashes/pms-infrastructure/0.0.4.0/pms-infrastructure.cabal)
hackage2nix: user error (cannot parse cabal file /nix/store/xk82157yf0986i80f19wvmwjq45jvgvf-unpacked-cabal-hashes/pms-infra-watch/0.0.3.0/pms-infra-watch.cabal)
hackage2nix: user error (cannot parse cabal file /nix/store/xk82157yf0986i80f19wvmwjq45jvgvf-unpacked-cabal-hashes/pms-infra-socket/0.0.1.0/pms-infra-socket.cabal)
hackage2nix: user error (cannot parse cabal file /nix/store/xk82157yf0986i80f19wvmwjq45jvgvf-unpacked-cabal-hashes/pms-infra-cmdrun/0.0.2.0/pms-infra-cmdrun.cabal)
hackage2nix: user error (cannot parse cabal file /nix/store/xk82157yf0986i80f19wvmwjq45jvgvf-unpacked-cabal-hashes/pms-infra-procspawn/0.0.1.0/pms-infra-procspawn.cabal)
hackage2nix: user error (cannot parse cabal file /nix/store/xk82157yf0986i80f19wvmwjq45jvgvf-unpacked-cabal-hashes/pms-domain-service/0.0.4.0/pms-domain-service.cabal)
hackage2nix: thread blocked indefinitely in an MVar operation
```

Is this a Darwin thing?

I’m going to push out the changes to the `.yml` but not actually update the `.nix` file until I figure out what’s going on here.
