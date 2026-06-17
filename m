From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prisma-engine_7: fix `meta.mainProgram`
Date: Wed, 17 Jun 2026 14:40:06 +0000
Message-ID: <516204.rc3429037541@nixpkgs.nixlore.dev>
In-Reply-To: <516204.rc3180781249@nixpkgs.nixlore.dev>
References: <516204@nixpkgs.nixlore.dev> <516204.rc3180781249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516204#discussion_r3429037541
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prisma-engines_7/package.nix b/pkgs/by-name/pr/prisma-engines_7/package.nix
> @@ -54,7 +54,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      homepage = "https://www.prisma.io/";
>      license = lib.licenses.asl20;
>      platforms = lib.platforms.unix;
> -    mainProgram = "prisma";
> +    mainProgram = "schema-engine";

Dropping it would mean that `lib.getExe pkgs.prisma-engines_7` would return `"/nix/store//nix/store/...-prisma-engines_7/bin/prisma-engines_7"` which would be incorrect (and unusable...). It would also mean that `nix run` will not work.

I think this field make sense to keep as `schema-engine` is the only binary emitted by the derivation.
