From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: fix pkgsStatic build
Date: Tue, 16 Sep 2025 15:58:59 +0000
Message-ID: <443375.rc2352973079@nixpkgs.nixlore.dev>
In-Reply-To: <443375.rc2352804904@nixpkgs.nixlore.dev>
References: <443375@nixpkgs.nixlore.dev> <443375.rc2352804904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443375#discussion_r2352973079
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

I think it depends? For example with `pkgs.tree-sitter` they do exist, with `pkgsStatic.tree-sitter` rust will log a
```
warning: dropping unsupported crate type `cdylib` for target `x86_64-unknown-linux-musl`
```
and then not create `.so` files.
This comes from rustc, and not the Rust hooks from what I can see; so I don't know if there's a way we can know reliably ahead of time?

In my previous PR (#443365) I didn't even realize that it would impact pkgsStatic like that, so I'm not sure about the details here, guess I'll ask around.
