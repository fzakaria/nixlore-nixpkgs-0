From: "amaanq" <amaanq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: fix pkgsStatic build
Date: Wed, 17 Sep 2025 00:56:32 +0000
Message-ID: <443375.rc2353955971@nixpkgs.nixlore.dev>
In-Reply-To: <443375.rc2352804904@nixpkgs.nixlore.dev>
References: <443375@nixpkgs.nixlore.dev> <443375.rc2352804904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443375#discussion_r2353955971
X-GitHub-Login: amaanq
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

Hey :wave: I'm a bit confused, isn't `make` building the library? Why would rust influence this? I'm not super familiar with nixpkgs/how this flake works, so I'm sorry if my questions are stupid. Also, I'd be open to adding a dedicated static/shared target upstream if it would simplify things here.
