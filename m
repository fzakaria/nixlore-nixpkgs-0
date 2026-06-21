From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byterover-cli: init at 3.16.1
Date: Sun, 21 Jun 2026 06:02:55 +0000
Message-ID: <533625.rc3447983975@nixpkgs.nixlore.dev>
In-Reply-To: <533625.patch.05e303e5c0b0@nixpkgs.nixlore.dev>
References: <533625@nixpkgs.nixlore.dev> <533625.patch.05e303e5c0b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533625#discussion_r3447983975
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/by/byterover-cli/package.nix b/pkgs/by-name/by/byterover-cli/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  buildInputs = [ stdenv.cc.cc.lib ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/lib/byterover $out/bin
> +    tar xzf $src -C $out/lib/byterover --strip-components=1
> +    chmod +x $out/lib/byterover/bin/brv
> +    ln -sf $out/lib/byterover/bin/brv $out/bin/brv

`$out/lib/byterover/bin/brv` is a thin launcher script that locates node and runs it. I think it would be better to write our own wrapper instead.
```suggestion
    cat > "$out/bin/brv" << EOF
    #!${stdenv.shell}
    export BRV_BINPATH="$out/lib/byterover/bin"
    export BRV_DISABLE_AUTOUPDATE=1
    export BRV_REDIRECTED=1
    exec "$out/lib/byterover/bin/node" "$out/lib/byterover/bin/run" "\$@"
    EOF
    chmod +x $out/bin/brv
```
