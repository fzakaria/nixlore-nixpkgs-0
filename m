From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Thu, 03 Dec 2026 22:43:03 +0000
Message-ID: <591060.rc4792588079@nixpkgs.nixlore.dev>
In-Reply-To: <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
References: <591060@nixpkgs.nixlore.dev> <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591060#discussion_r4792588079
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/base.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/base.nix
> @@ -0,0 +1,213 @@
> [...]
> +
> +    install -Dm644 -t "$out/lib" libHSbase.a libHSbase_cbits.a
> +    cp -r --parents libraries/base "$out"
> +
> +    runHook postInstall
> +  '';
> +
> +  dontFixup = true;

I missed this the first time. `dontConfigure` and `dontBuild` sometimes make sense to add when those phases don't apply to avoid setup hooks from doing incorrect things, but AFAICT there aren't any setup hooks that cause issues during `fixup`, and I don't think I've ever seen `dontFixup = true` in any other drv before?
