From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] servo: 0-unstable-2025-07-30 -> 0.0.1-unstable-2025-10-20
Date: Wed, 22 Oct 2025 09:43:16 +0000
Message-ID: <453957.rc2451263485@nixpkgs.nixlore.dev>
In-Reply-To: <453957.patch.bd66b2590a62@nixpkgs.nixlore.dev>
References: <453957@nixpkgs.nixlore.dev> <453957.patch.bd66b2590a62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453957#discussion_r2451263485
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
> @@ -141,6 +147,14 @@ rustPlatform.buildRustPackage {
> [...]
> +  # preBuild = ''
> +  #   pushd ../servo-*-vendor/mozjs*sys*/
> +  #   cat Cargo.toml
> +  #   cargo metadata
> +  #   exit 1
> +  # '';
> +
>    env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-I${lib.getInclude stdenv.cc.libcxx}/include/c++/v1";

```suggestion
  env.NIX_CFLAGS_COMPILE = toString (
    [
      # mozjs-sys fails with:
      #  cc1plus: error: '-Wformat-security' ignored without '-Wformat' 
      "-Wno-error=format-security"
    ]
    ++ lib.optional stdenv.hostPlatform.isDarwin "-I${lib.getInclude stdenv.cc.libcxx}/include/c++/v1"
  );
```
