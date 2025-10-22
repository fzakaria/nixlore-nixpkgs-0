From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] servo: 0-unstable-2025-07-30 -> 0.0.1-unstable-2025-10-20
Date: Wed, 22 Oct 2025 09:42:54 +0000
Message-ID: <453957.rc2451260950@nixpkgs.nixlore.dev>
In-Reply-To: <453957.patch.bd66b2590a62@nixpkgs.nixlore.dev>
References: <453957@nixpkgs.nixlore.dev> <453957.patch.bd66b2590a62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453957#discussion_r2451260950
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
> @@ -108,11 +108,16 @@ rustPlatform.buildRustPackage {
> [...]
>  
>    env.UV_PYTHON = customPython.interpreter;
>  
> +  postPatch = ''
> +    # substituteInPlace ../servo-*-vendor/.cargo/config.toml \
> +    #   --replace-fail "@vendor@" "$cargoDeps"
> +    rm ../servo-*-vendor/.cargo/config.toml
> +  '';

```suggestion

    # mozjs-sys attempts to find the header path of the icu_capi crate through cargo-metadata at build time.
    # Unfortunately, cargo-metadata also attempts to fetch optional, disabled crates in the process.
    # As these are not part of servo's Cargo.lock, they are not included in our cache and cargo-metadata fails.
    # We work around this by finding the header path ourselves and substituting the invocation in mozjs-sys' build.rs.
    icu_capi_dir=$(find $cargoDepsCopy -maxdepth 2 -type d -name icu_capi-\*)
    icu_c_include_path="$icu_capi_dir/bindings/c"
    substituteInPlace $cargoDepsCopy/mozjs_sys-*/build.rs \
      --replace-fail "let icu_c_include_path = get_icu_capi_include_path();" "let icu_c_include_path = \"$icu_c_include_path\".to_string();"
  '';
```

This fixes the mentioned issue. Note that mozjs-sys still fails for an unrelated reason later (see other comment).
