From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fasm: migrate to by-name
Date: Thu, 03 Dec 2026 21:24:20 +0000
Message-ID: <594204.rc4791711083@nixpkgs.nixlore.dev>
In-Reply-To: <594204.patch.bb533f6aedab@nixpkgs.nixlore.dev>
References: <594204@nixpkgs.nixlore.dev> <594204.patch.bb533f6aedab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594204#discussion_r4791711083
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fasm/package.nix b/pkgs/by-name/fa/fasm/package.nix
> @@ -1,17 +1,19 @@
> [...]
> +  stdenv,
>    fasm-bin,
> -  isx86_64,
> +  isx86_64 ? stdenv.hostPlatform.isx86_64,
> +  pkgsi686Linux,
> +  # Run the updater with native tools rather than the 32-bit bootstrap tools.
>    updateScript ? fasm-bin.updateScript,
>  }:

```suggestion
{
  lib,
  callPackage,
  pkgsi686Linux,
  stdenvNoCC,
  isx86_64 ? stdenvNoCC.hostPlatform.isx86_64,
  updateScript ? callPackage ({ fasm-bin }: fasm-bin.updateScript) { },
  ...
}@args:

let
  # Link the helpers against 32-bit libc
  stdenv = args.stdenv or pkgsi686Linux.stdenv;
  # When cross-compiling from x86_64 to i686, run the x86_64 fasm-bin
  fasm-bin = args.fasm-bin or (pkgsi686Linux.callPackage ({ fasm-bin }: fasm-bin) { });
in
```
