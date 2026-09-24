From: "bet4it" <bet4it@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fff-c: init at 0.11.0
Date: Thu, 24 Sep 2026 01:56:58 +0000
Message-ID: <566135.rc4089057369@nixpkgs.nixlore.dev>
In-Reply-To: <566135.rc4087583002@nixpkgs.nixlore.dev>
References: <566135@nixpkgs.nixlore.dev> <566135.rc4087583002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566135#discussion_r4089057369
X-GitHub-Login: bet4it
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ff/fff-c/package.nix b/pkgs/by-name/ff/fff-c/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +  env.LIBGIT2_NO_VENDOR = "1";
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    ${buildPackages.rust.envVars.setEnv} cargo cbuild -p fff-c -j $NIX_BUILD_CORES --release --frozen --prefix=${placeholder "out"} --target ${stdenv.hostPlatform.rust.rustcTarget}
> +    runHook postBuild
> +  '';

Thanks for the review!

`fff-c` is a C-compatible library (C ABI) rather than a standalone Rust executable. Unlike `cargoBuildHook` and `cargoInstallHook` which invoke `cargo build` and `cargo install` to produce Rust binaries in `$out/bin`, `cargo-c` (`cargo cbuild` / `cinstall` / `ctest`) is required to:
- Generate C headers via `cbindgen` into `$out/include`
- Generate and install pkg-config metadata (`fff_c.pc`) into `$out/lib/pkgconfig`
- Build and install versioned shared and static C libraries (`libfff_c.so`, `libfff_c.a`) into `$out/lib`

Other C libraries packaged with `cargo-c` in Nixpkgs use the same pattern:
- `libdovi`: https://github.com/NixOS/nixpkgs/blob/d27065d3a7f3b15734e9f2ae09d24abd5fad9012/pkgs/by-name/li/libdovi/package.nix#L28-L44
- `secretspec-ffi`: https://github.com/NixOS/nixpkgs/blob/d27065d3a7f3b15734e9f2ae09d24abd5fad9012/pkgs/by-name/se/secretspec-ffi/package.nix#L34-L56
- `rustls-ffi`: https://github.com/NixOS/nixpkgs/blob/d27065d3a7f3b15734e9f2ae09d24abd5fad9012/pkgs/by-name/ru/rustls-ffi/package.nix#L43-L59
