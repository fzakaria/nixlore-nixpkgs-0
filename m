From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghc: provide JavaScript CPP command for ghcjs build
Date: Thu, 30 Oct 2025 02:39:30 +0000
Message-ID: <456260.rc2476243931@nixpkgs.nixlore.dev>
In-Reply-To: <456260.patch.44f1db823f47@nixpkgs.nixlore.dev>
References: <456260@nixpkgs.nixlore.dev> <456260.patch.44f1db823f47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456260#discussion_r2476243931
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -859,6 +859,12 @@ stdenv.mkDerivation (
> [...]
>        "windres command" "${toolPath "windres" installCC}"
>      ''
> +    + lib.optionalString stdenv.targetPlatform.isGhcjs ''
> +      ghc-settings-edit "$settingsFile" \
> +        "JavaScript CPP command" "${toolPath "cc" installCC}"
> +      ghc-settings-edit "$settingsFile" \
> +        "JavaScript CPP flags" "-E"
> +    ''

Huh something must have changed between 9.10 and 9.12.

> For example, nix build nixpkgs#pkgsCross.ghcjs.haskellPackages.ghcjs-base fails in nixpkgs master and succeeds after aplying this PR.
```
$ nix-build -A pkgsCross.ghcjs.haskell.packages.ghc910.ghcjs-base   
javascript-unknown-ghcjs-ghc-9.10.3: JavaScript C pre-processor: could not execute: 
error: builder for '/nix/store/1pxx7qhjygnh45ndnk59gvap68z9r31c-ghcjs-base-0.8.0.4.drv' failed with exit code 1;

$ nix-build -A pkgsCross.ghcjs.haskell.packages.ghc912.ghcjs-base   
/nix/store/fqa9r4g96yawybhaki7qdprb9v8s35mx-ghcjs-base-0.8.0.4
```


```suggestion
    + lib.optionalString (stdenv.targetPlatform.isGhcjs && lib.versionOlder version "9.12") ''
      ghc-settings-edit "$settingsFile" \
        "JavaScript CPP command" "${toolPath "cc" installCC}"
      ghc-settings-edit "$settingsFile" \
        "JavaScript CPP flags" "-E"
    ''
```
