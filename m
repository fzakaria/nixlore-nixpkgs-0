From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mkDerivation: avoid sed-ing missing file
Date: Sat, 21 Nov 2026 12:35:09 +0000
Message-ID: <529907.rc4652491821@nixpkgs.nixlore.dev>
In-Reply-To: <529907.rc4646499571@nixpkgs.nixlore.dev>
References: <529907@nixpkgs.nixlore.dev> <529907.rc4646499571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529907#discussion_r4652491821
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -688,7 +688,12 @@ lib.fix (
>          # cabal2nix-generated expressions run hpack not until prePatch to create
>          # the .cabal file (if necessary)
>          + lib.optionalString (!dontConvertCabalFileToUnix) ''
> -          sed -i -e 's/\r$//' *.cabal
> +          echo -n 'Converting to the following .cabal files to UNIX line endings: '

Thanks! Done.
