From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cabal-install: fix build when cross compiling
Date: Sun, 22 Feb 2026 16:51:16 +0000
Message-ID: <490936.rc2838250155@nixpkgs.nixlore.dev>
In-Reply-To: <490936.patch.04349a7338b7@nixpkgs.nixlore.dev>
References: <490936@nixpkgs.nixlore.dev> <490936.patch.04349a7338b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490936#discussion_r2838250155
X-GitHub-Login: wolfgangwalther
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

We do still want to call `wrapProgram` even in the cross-non-execute case, right? It's just the `man` part that should not run here.
