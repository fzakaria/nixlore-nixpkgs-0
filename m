From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: fix pkgsStatic build
Date: Tue, 16 Sep 2025 15:00:28 +0000
Message-ID: <443365.rc2352808171@nixpkgs.nixlore.dev>
In-Reply-To: <443365.patch.08ff59ae8495@nixpkgs.nixlore.dev>
References: <443365@nixpkgs.nixlore.dev> <443365.patch.08ff59ae8495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443365#discussion_r2352808171
X-GitHub-Login: SuperSandro2000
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

Like in the treesitter PR, I would rather try to fix the condition if possible as -f will not report errors.
