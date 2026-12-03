From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Thu, 03 Dec 2026 22:54:49 +0000
Message-ID: <591060.rc4792714349@nixpkgs.nixlore.dev>
In-Reply-To: <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
References: <591060@nixpkgs.nixlore.dev> <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591060#discussion_r4792714349
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/inst.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/inst.nix
> @@ -0,0 +1,194 @@
> [...]
> +    sed -i \
> +      -e 's|^        library_dirs   =  \[ "\$libdir"$|        library_dirs   =  [ "$libdir", "${lib.getLib gmp}/lib"|' \
> +      -e 's/^        extra_cc_opts  = \[\],$/        extra_cc_opts  = [ "-std=gnu89", "-fpermissive", "-w", "-fwrapv", "-fno-pie" ],/' \
> +      -e '/^        extra_ld_opts  =$/{n;s/^         \[$/         [ "-no-pie",/}' \
> +      ghc/rts/package.conf.in
> +    grep -q '"\$libdir", "${lib.getLib gmp}/lib"' ghc/rts/package.conf.in
> +    grep -q '"-fwrapv", "-fno-pie" \],' ghc/rts/package.conf.in
> +    grep -q '^         \[ "-no-pie",$' ghc/rts/package.conf.in

I'm sorry, this is basically unreadable. Please create `.patch` files for this instead.
