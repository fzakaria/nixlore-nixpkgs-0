From: "katrinafyi" <katrinafyi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mkDerivation: avoid sed-ing missing file
Date: Tue, 09 Jun 2026 12:20:41 +0000
Message-ID: <529907.rc3380512455@nixpkgs.nixlore.dev>
In-Reply-To: <529907.patch.1daa01865357@nixpkgs.nixlore.dev>
References: <529907@nixpkgs.nixlore.dev> <529907.patch.1daa01865357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529907#discussion_r3380512455
X-GitHub-Login: katrinafyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -684,7 +684,8 @@ lib.fix (
>          # cabal2nix-generated expressions run hpack not until prePatch to create
>          # the .cabal file (if necessary)
>          + lib.optionalString (!dontConvertCabalFileToUnix) ''
> -          sed -i -e 's/\r$//' *.cabal
> +          echo -n 'Converting to UNIX line endings: '

```suggestion
          echo -n 'Converting all cabal files to UNIX line endings: '
```
