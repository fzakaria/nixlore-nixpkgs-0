From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Sat, 05 Dec 2026 14:55:47 +0000
Message-ID: <591060.rc4811534912@nixpkgs.nixlore.dev>
In-Reply-To: <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
References: <591060@nixpkgs.nixlore.dev> <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591060#discussion_r4811534912
X-GitHub-Login: Pandapip1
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

Why is this necessary? You could add those all to `srcs` and then use a custom `unpackPhase`, which would be the more standard way to do it
