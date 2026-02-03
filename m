From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] treewide: move NIX_LDFLAGS into env for structuredAttrs (t-z)
Date: Tue, 03 Feb 2026 11:16:12 +0000
Message-ID: <486082.rc2758562351@nixpkgs.nixlore.dev>
In-Reply-To: <486082.rc2758375779@nixpkgs.nixlore.dev>
References: <486082@nixpkgs.nixlore.dev> <486082.rc2758375779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486082#discussion_r2758562351
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unicorn-angr/package.nix b/pkgs/by-name/un/unicorn-angr/package.nix
> @@ -23,8 +23,10 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ];
>  
> -  # Ensure the linker is using atomic when compiling for RISC-V, otherwise fails
> -  NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isRiscV "-latomic";
> +  env = lib.optionalAttrs stdenv.hostPlatform.isRiscV {
> +    # Ensure the linker is using atomic when compiling for RISC-V, otherwise fails
> +    NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isRiscV "-latomic";
> +  };

Thanks (and thanks for the other reviews) - fixed.
