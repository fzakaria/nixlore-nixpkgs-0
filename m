From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: fix pkgsStatic build
Date: Wed, 17 Sep 2025 00:56:14 +0000
Message-ID: <443375.rc2353955727@nixpkgs.nixlore.dev>
In-Reply-To: <443375.rc2352804904@nixpkgs.nixlore.dev>
References: <443375@nixpkgs.nixlore.dev> <443375.rc2352804904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443375#discussion_r2353955727
X-GitHub-Login: jcaesar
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

Something like
```
 ${lib.optionalString (!enableShared && !stdenv.hostPlatform.isStatic) "rm $out/lib/*.so{,.*}"}
 ```
 miight do the trick. But for no real benefit over `rm -f` I can see. On the other hand side, using a complex condition risks leaving the files when they should be deleted and failing when they were expected to exist but didn't.
 
 If `!enableShared`, we don't want those `.so` files, no matter whether they were built or not. `rm -f` does well for that. Not having them built in the first place would sure be neater, but I'm not aware of a neat way to do that.
