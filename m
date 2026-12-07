From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Mon, 07 Dec 2026 00:55:20 +0000
Message-ID: <591060.rc4819816175@nixpkgs.nixlore.dev>
In-Reply-To: <591060.rc4811534912@nixpkgs.nixlore.dev>
References: <591060@nixpkgs.nixlore.dev> <591060.rc4811534912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591060#discussion_r4819816175
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/stage2.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/stage2.nix
> @@ -0,0 +1,292 @@
> [...]
> +        cp -r --no-preserve=mode ${tree.parsers}/. "$compilerDir/"
> +        cp ${tree.primops}/primops.txt "$compilerDir/prelude/"
> +        cp ${tree.primops}/primop-*.hs-incl "$compilerDir/"
> +        substitute ${tree.config}/Config.hs "$compilerDir/main/Config.hs" \
> +          --replace-fail 'cBooterVersion        = "4.08.2"' 'cBooterVersion        = "6.2.2"'
> +        rm -r "$out/ghc/includes"
> +        cp -r --no-preserve=mode ${tree}/ghc/includes "$out/ghc/includes"
> +      '';

It's the source of haskell98 and stages 2 to 5 and their links, so it's put together once.  They now take it as `src` with the default unpackPhase.
