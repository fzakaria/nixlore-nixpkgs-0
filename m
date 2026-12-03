From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Thu, 03 Dec 2026 22:38:41 +0000
Message-ID: <591060.rc4792542644@nixpkgs.nixlore.dev>
In-Reply-To: <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
References: <591060@nixpkgs.nixlore.dev> <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591060#discussion_r4792542644
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/boot.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/boot.nix
> @@ -0,0 +1,94 @@
> [...]
> +    cat > "$out/bin/ghc" <<EOF
> +    #!${stdenv.shell}
> +    ulimit -s unlimited 2>/dev/null
> +    exec ${lib.getExe stage3} -B${stage3}/topdir -package-conf "$out/package.conf" "\$@"
> +    EOF
> +    chmod +x "$out/bin/ghc"
> +    ln -s ghc "$out/bin/ghc-6.2.2"
> +    "$out/bin/ghc" --numeric-version | grep -qx 6.2.2

Why not just add `installCheckHook` to `nativeCheckHooks`?
