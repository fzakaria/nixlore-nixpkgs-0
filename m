From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.{compiler,packages}.microhs: init at 0.15.4.0
Date: Tue, 09 Dec 2025 00:07:56 +0000
Message-ID: <460845.rc2600579393@nixpkgs.nixlore.dev>
In-Reply-To: <460845.rc2590608257@nixpkgs.nixlore.dev>
References: <460845@nixpkgs.nixlore.dev> <460845.rc2590608257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460845#discussion_r2600579393
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/microhs/boot.nix b/pkgs/development/compilers/microhs/boot.nix
> @@ -0,0 +1,50 @@
> [...]
> +    mkdir -p "$out/bin" "$out/share/microhs-hugs"
> +    cp -r . "$out/share/microhs-hugs/src"
> +
> +    {
> +      printf ${lib.escapeShellArg ''
> +        #!${runtimeShell}
> +        s='%s/share/microhs-hugs/src'
> +        exec ${hugs}/bin/runhugs "+P$s/hugs:$s/src:$s/paths:{Hugs}/packages/*:hugs/obj" -98 +o +w -h100m "$s/hugs/Main.hs" "$@"

The included combinator file has been compiled from the Haskell source files using MicroHs, which was itself presumably compiled by the maintainer using GHC or an older version of MicroHs. As a result, it is inherently less trustworthy than the readable source code, so we would rather not use it if we don't have to.
