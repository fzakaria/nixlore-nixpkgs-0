From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: avoid massive chain of optionalAttrs
Date: Wed, 05 Aug 2026 22:37:03 +0000
Message-ID: <542082.c5198183604@nixpkgs.nixlore.dev>
In-Reply-To: <542082@nixpkgs.nixlore.dev>
References: <542082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542082#issuecomment-5198183604
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

checkPhase is already defined at line 859, and installPhase at line 885. Currently the entirety of haskellPackages doesn't evaluate with this PR.
```
$ nix-env --option eval-system x86_64-linux -f . -qa -A haskellPackages --drv-path --json
error:
       … while evaluating the attribute 'git-annex'
         at pkgs/development/haskell-modules/configuration-common.nix:675:3
       error: dynamic attribute 'checkPhase' already defined at
              pkgs/development/haskell-modules/generic-builder.nix:859:5
       at pkgs/development/haskell-modules/generic-builder.nix:1122:5:
         1122|     ${if args ? checkPhase then "checkPhase" else null} = args.checkPhase;
```

We probably want to make the attribute conditional instead? Something like


```nix
    checkPhase = if args ? checkPhase then args.checkPhase else
        ''
          runHook preCheck
          ...
        '';
```
