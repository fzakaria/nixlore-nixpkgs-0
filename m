From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wasmer: 5.0.4 -> 7.1.0, add v8 support
Date: Tue, 05 May 2026 23:25:14 +0000
Message-ID: <516705.rc3192129555@nixpkgs.nixlore.dev>
In-Reply-To: <516705.rc3192096588@nixpkgs.nixlore.dev>
References: <516705@nixpkgs.nixlore.dev> <516705.rc3192096588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516705#discussion_r3192129555
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wasmer/package.nix b/pkgs/by-name/wa/wasmer/package.nix
> @@ -1,61 +1,155 @@
> [...]
> +    };
> +
> +  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    install -Dm755 target/release/libwasmer.dylib $out/lib/libwasmer.dylib
> +    if pc="$(WASMER_DIR="" target/release/wasmer config --pkg-config 2>/dev/null)"; then
> +      mkdir -p "$out/lib/pkgconfig"
> +      printf '%s\n' "$pc" > "$out/lib/pkgconfig/wasmer.pc"
> +    fi

So this is failing? What's the error?
```
    + lib.optionalString stdenv.hostPlatform.isDarwin ''
      substituteInPlace Makefile \
        --replace-fail 'install: install-wasmer install-capi-headers install-capi-lib install-pkgconfig install-misc' \
                       'install: install-wasmer install-capi-headers install-misc'
    '';
```
