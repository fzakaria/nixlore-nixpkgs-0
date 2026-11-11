From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modrinth-app-unwrapped: fix build; turbo-unwrapped: 2.11.7 -> 2.11.10
Date: Wed, 11 Nov 2026 14:33:08 +0000
Message-ID: <584442.rc4539155963@nixpkgs.nixlore.dev>
In-Reply-To: <584442.rc4538566419@nixpkgs.nixlore.dev>
References: <584442@nixpkgs.nixlore.dev> <584442.rc4538566419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584442#discussion_r4539155963
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turbo-unwrapped/package.nix b/pkgs/by-name/tu/turbo-unwrapped/package.nix
> @@ -66,7 +72,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    env = {
>      # Use vendored ghostty source and dependencies.
>      GHOSTTY_SOURCE_DIR = ghostty-src;
> -    GHOSTTY_ZIG_SYSTEM_DIR = ghostty-deps;
> +    GHOSTTY_ZIG_SYSTEM_DIR = callPackage ./deps.nix {
> +      name = "${finalAttrs.pname}-cache-${finalAttrs.version}";
> +    };

I tried it but it doesn't unpack the dependencies (turbo now requires it). It keeps them in the archive (I couldn't find a way to change that), so I switched to zon2nix. Maybe someone with more Zig experience knows how to fix it. The official ghostty package also uses zon2nix.
