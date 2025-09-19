From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: fix pkgsStatic build
Date: Fri, 19 Sep 2025 19:26:47 +0000
Message-ID: <443365.rc2364288259@nixpkgs.nixlore.dev>
In-Reply-To: <443365.rc2352808171@nixpkgs.nixlore.dev>
References: <443365@nixpkgs.nixlore.dev> <443365.rc2352808171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443365#discussion_r2364288259
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wasmtime/package.nix b/pkgs/by-name/wa/wasmtime/package.nix
> @@ -65,8 +65,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      in
>      ''
>        moveToOutput lib $dev
> -      ${lib.optionalString (!enableShared) "rm $dev/lib/*.so{,.*}"}
> -      ${lib.optionalString (!enableStatic) "rm $dev/lib/*.a"}
> +      ${lib.optionalString (!enableShared) "rm -f $dev/lib/*.so{,.*}"}
> +      ${lib.optionalString (!enableStatic) "rm -f $dev/lib/*.a"}

I think discussion on the related PR suggests `rm -f` is the easiest solution.
