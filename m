From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_12: 12.3.4 -> 12.9.0
Date: Sat, 03 Oct 2026 09:55:23 +0000
Message-ID: <566850.rc4172627955@nixpkgs.nixlore.dev>
In-Reply-To: <566850.patch.214068de1f05@nixpkgs.nixlore.dev>
References: <566850@nixpkgs.nixlore.dev> <566850.patch.214068de1f05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566850#discussion_r4172627955
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/generic-rust.nix b/pkgs/development/tools/pnpm/generic-rust.nix
> @@ -34,6 +34,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>    ];
>  
> +  patches = [
> +    # upstream duplicates some sources in .cargo/config.toml
> +    # that's also defined in Cargo.toml, cargo fails with duplicate definitions
> +    ./remove-pnpm-managed-cargo-sources.patch
> +  ];
> +

This patch file is fragile as upstream changes .cargo/config.toml frequently, e.g. the current patch doesn't work for 3 near versions: 12.8.0, 12.8.1 or 12.9.0.
The [AUR package](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=pnpm-rust#n16) solves this by deleting the pnpm managed stuff with `sed`:
```suggestion
  patchPhase = ''
    runHook prePatch

    # upstream duplicates some sources in .cargo/config.toml
    # that's also defined in Cargo.toml, cargo fails with duplicate definitions
    sed -i '/# >>> pnpm-managed cargo sources >>>/,/# <<< pnpm-managed cargo sources <<</d' .cargo/config.toml

    runHook postPatch
  '';
```
(I meant to replace the current `patches` with this `patchPhase`, not add the latter after the former.)
