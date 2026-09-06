From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.callCabal2nix: support newer cabal-version
Date: Sun, 06 Sep 2026 13:47:02 +0000
Message-ID: <559554.rc3944126764@nixpkgs.nixlore.dev>
In-Reply-To: <559554.rc3943550686@nixpkgs.nixlore.dev>
References: <559554@nixpkgs.nixlore.dev> <559554.rc3943550686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559554#discussion_r3944126764
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -192,7 +192,7 @@ let
>      in
>      buildPackages.runCommand "cabal2nix-${name}"
>        {
> -        nativeBuildInputs = [ buildPackages.cabal2nix-unwrapped ];
> +        nativeBuildInputs = [ buildPackages.haskellPackages.cabal2nix-unstable ];

> `cabal2nix-unstable` is “wrapped”, i.e. pulls in `nix-prefetch-*`

I do not think so.  I `grep`ed cabal2nix-unstable in Nixpkgs and did not see it pulls in that.  In addition, this command shows nothing:

```console
nix derivation show nixpkgs#haskellPackages.cabal2nix-unstable | rg prefetch
```

BTW, a different package `pkgs.cabal2nix` does pull in `nix-prefetch-*`.
