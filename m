From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fasm: migrate to by-name
Date: Thu, 03 Dec 2026 21:24:31 +0000
Message-ID: <594204.rc4791713718@nixpkgs.nixlore.dev>
In-Reply-To: <594204.patch.bb533f6aedab@nixpkgs.nixlore.dev>
References: <594204@nixpkgs.nixlore.dev> <594204.patch.bb533f6aedab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594204#discussion_r4791713718
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fasm/package.nix b/pkgs/by-name/fa/fasm/package.nix
> @@ -1,17 +1,19 @@
> [...]
> +  # Run the updater with native tools rather than the 32-bit bootstrap tools.
>    updateScript ? fasm-bin.updateScript,
>  }:
>  
> -stdenv.mkDerivation {
> -  inherit (fasm-bin) version src meta;
> +pkgsi686Linux.stdenv.mkDerivation {
> +  inherit (pkgsi686Linux.fasm-bin) version src meta;

```suggestion
stdenv.mkDerivation {
  inherit (fasm-bin) version src meta;
```
