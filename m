From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Thu, 03 Dec 2026 22:43:37 +0000
Message-ID: <591060.rc4792594469@nixpkgs.nixlore.dev>
In-Reply-To: <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
References: <591060@nixpkgs.nixlore.dev> <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591060#discussion_r4792594469
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/boot.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/boot.nix
> @@ -0,0 +1,94 @@
> [...]
> +    # ghc-pkg's Main.hs includes ghc/includes/config.h from the configured tree
> +    tar xjf ${tree.src} ghc-6.2.2/libraries/parsec
> +    TMPDIR=$(mktemp -d -p "$NIX_BUILD_TOP"); export TMPDIR
> +    P=${tree}/ghc/utils/ghc-pkg
> +    mkdir ghc-pkg-obj
> +    (ulimit -v 8000000; "$out/bin/ghc" -v1 --make -cpp -DPKG_TOOL -DWANT_PRETTY -O "-I$P" "-i$P" \
> +       -odir ghc-pkg-obj -hidir ghc-pkg-obj -o "$out/bin/ghc-pkg.bin" "$P/Main.hs")
> +    cat > "$out/bin/ghc-pkg" <<EOF

Again, might be worth splitting off into its own file, `replaceVars`, `install`.
