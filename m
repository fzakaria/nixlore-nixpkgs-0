From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] validator-nu: 25.12.12 -> 26.11.9.2
Date: Sat, 30 May 2026 06:05:57 +0000
Message-ID: <522875.rc3328280168@nixpkgs.nixlore.dev>
In-Reply-To: <522875.patch.a7642116e832@nixpkgs.nixlore.dev>
References: <522875@nixpkgs.nixlore.dev> <522875.patch.a7642116e832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522875#discussion_r3328280168
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/validator-nu/package.nix b/pkgs/by-name/va/validator-nu/package.nix
> @@ -45,16 +47,40 @@ let
> [...]
> +      if [ -d "$PWD/.m2" ]; then
> +        cp -r "$PWD/.m2" "$out/"
> +      fi
>      '';
> 
>      outputHashMode = "recursive";
> -    outputHash = "sha256-8cMoLeOnKNqisezkVS2UeVW11gtkGmhvQWrbSVuqbb8=";
> +    outputHash = "sha256-aoap7AlxbK+2+izbRvN2PvkjpxvcdILKxiLlscRXTxc=";

This hash must be either wrong or nondeterministic.

```
error: hash mismatch in fixed-output derivation '/nix/store/0cr3bc0v6asm5jzf1gx17r34qnkz650c-validator-nu-deps-26.5.21.drv':
         specified: sha256-aoap7AlxbK+2+izbRvN2PvkjpxvcdILKxiLlscRXTxc=
            got:    sha256-aS8M/OZ3kgu+NYgdHfGqWzLJbl3foIWQly4sZceQ6y0=
```
