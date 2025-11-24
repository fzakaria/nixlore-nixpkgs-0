From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.buildRustPackage: Pass `env.RUSTFLAGS` only when specified or needed to fix builds
Date: Mon, 24 Nov 2025 22:38:27 +0000
Message-ID: <464707.rc2557929177@nixpkgs.nixlore.dev>
In-Reply-To: <464707.patch.978d298b4b94@nixpkgs.nixlore.dev>
References: <464707@nixpkgs.nixlore.dev> <464707.patch.978d298b4b94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464707#discussion_r2557929177
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
> @@ -89,17 +89,19 @@ lib.extendMkDerivation {
> [...]
> +      env =
> +        let
> +          isDarwinDebug = stdenv.hostPlatform.isDarwin && buildType == "debug";
> +        in
> +        {
> +          PKG_CONFIG_ALLOW_CROSS = if stdenv.buildPlatform != stdenv.hostPlatform then 1 else 0;
> +          RUST_LOG = logLevel;
> +          ${if args ? RUSTFLAGS || isDarwinDebug then "RUSTFLAGS" else null} =

Maybe it's worth adding a comment like:
```suggestion
          # Prevent shadowing *_RUSTFLAGS environment variables
          ${if args ? RUSTFLAGS || isDarwinDebug then "RUSTFLAGS" else null} =
```
