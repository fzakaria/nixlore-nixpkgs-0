From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: fix find expression in preInstall, move libdenort.so to its own output
Date: Mon, 17 Aug 2026 02:06:22 +0000
Message-ID: <548804.rc3793422985@nixpkgs.nixlore.dev>
In-Reply-To: <548804.rc3789533324@nixpkgs.nixlore.dev>
References: <548804@nixpkgs.nixlore.dev> <548804.rc3789533324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548804#discussion_r3793422985
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
> @@ -236,14 +237,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> -      -name "libtest_napi${stdenv.hostPlatform.extensions.sharedLibrary}" \
> +      -name "libtest_napi${stdenv.hostPlatform.extensions.sharedLibrary}" \) \
>        -delete
>    '';
>  
>    postInstall = ''
>      moveToOutput "bin/denort" "$denort"
> +    moveToOutput "lib/libdenort.so" "$libdenort"

Done.
