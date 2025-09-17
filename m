From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: fix pkgsStatic build
Date: Wed, 17 Sep 2025 09:41:28 +0000
Message-ID: <443375.rc2354927615@nixpkgs.nixlore.dev>
In-Reply-To: <443375.rc2352804904@nixpkgs.nixlore.dev>
References: <443375@nixpkgs.nixlore.dev> <443375.rc2352804904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443375#discussion_r2354927615
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
> @@ -209,8 +218,8 @@ rustPlatform.buildRustPackage {
>  
>    postInstall = ''
>      PREFIX=$out make install
> -    ${lib.optionalString (!enableShared) "rm $out/lib/*.so{,.*}"}
> -    ${lib.optionalString (!enableStatic) "rm $out/lib/*.a"}
> +    ${lib.optionalString (!enableShared) "rm -f $out/lib/*.so{,.*}"}
> +    ${lib.optionalString (!enableStatic) "rm -f $out/lib/*.a"}

@amaanq right now we're using `rustPlatform.buildRustPackage` to run Rust in the  setup/configure/build/check phases, then just use the `make install` target in `postInstall` to install `$out/{include,lib}`.

> I'd be open to adding a dedicated static/shared target upstream

that'd be great so that we don't have to run the sed stuff in the `postPatch` in future versions.
