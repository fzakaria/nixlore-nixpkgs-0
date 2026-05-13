From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stellar-core: 19.14.0 -> 26.0.1; adopt package
Date: Wed, 13 May 2026 23:54:25 +0000
Message-ID: <517032.rc3238138513@nixpkgs.nixlore.dev>
In-Reply-To: <517032.patch.37520ebf0084@nixpkgs.nixlore.dev>
References: <517032@nixpkgs.nixlore.dev> <517032.patch.37520ebf0084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517032#discussion_r3238138513
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stellar-core/package.nix b/pkgs/by-name/st/stellar-core/package.nix
> @@ -69,6 +131,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      substituteInPlace src/Makefile.am --replace '$$vers' 'stellar-core ${finalAttrs.version}';
> +    substituteInPlace src/Makefile.am \
> +      --replace-fail 'CARGO=cargo +$(RUST_TOOLCHAIN_CHANNEL)' 'CARGO=cargo'
> +    substituteInPlace src/Makefile.am \
> +      --replace-fail \
> +        'RUSTC_WRAPPER="$(RUSTC_WRAPPER)" CARGO_HTTP_MULTIPLEXING=false $(CARGO) install --force --locked --root $(RUST_BUILD_DIR) cxxbridge-cmd --version 1.0.68' \
> +        'install -Dm755 ${lib.getExe cxxbridge-cmd} $(RUST_CXXBRIDGE)'
> +    substituteInPlace src/Makefile.am \

```suggestion
        'install -Dm755 ${lib.getExe cxxbridge-cmd} $(RUST_CXXBRIDGE)' \
```
