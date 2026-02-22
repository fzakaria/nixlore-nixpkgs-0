From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cabal-install: fix build when cross compiling
Date: Sun, 22 Feb 2026 18:54:03 +0000
Message-ID: <490936.rc2838374559@nixpkgs.nixlore.dev>
In-Reply-To: <490936.rc2838250155@nixpkgs.nixlore.dev>
References: <490936@nixpkgs.nixlore.dev> <490936.rc2838250155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490936#discussion_r2838374559
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -1940,13 +1941,15 @@ builtins.intersectAttrs super {
> [...]
> +      old.postInstall
> +      + lib.optionalString canExecute ''
> +        mkdir -p "$out/share/man/man1"
> +        "$out/bin/cabal" man --raw > "$out/share/man/man1/cabal.1"
> +
> +        wrapProgram "$out/bin/cabal" \
> +          --prefix PATH : "${pkgs.lib.makeBinPath [ pkgs.groff ]}"
> +      '';

Oooh good point. Changed that but won't be able to test a cross build the next few days
