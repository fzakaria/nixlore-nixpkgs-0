From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yara-x: add `versionCheckHook`, enable fat LTO
Date: Fri, 19 Dec 2025 15:54:24 +0000
Message-ID: <463750.rc2635526127@nixpkgs.nixlore.dev>
In-Reply-To: <463750.rc2634631941@nixpkgs.nixlore.dev>
References: <463750@nixpkgs.nixlore.dev> <463750.rc2634631941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463750#discussion_r2635526127
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yara-x/package.nix b/pkgs/by-name/ya/yara-x/package.nix
> @@ -23,6 +22,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    cargoHash = "sha256-CT+walpFIFTaO480ATHO1E38K9Tw14QqLRYzztWQmeA=";
>  
> +  CARGO_PROFILE_RELEASE_LTO = "fat";
> +  CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "1";

I have not found a way to override which profile Rust compiles with in `nixpkgs`. Just tried it again but the `PROFILE` variable in https://doc.rust-lang.org/cargo/reference/environment-variables.html#environment-variables-cargo-sets-for-build-scripts doesn't do anything:

```
nixbld1    51436  9.3  0.2 1046636 70224 ?       Sl   15:47   0:00              \_ /nix/store/7p3nmbil903hjk0b66a0073s8kynaygg-cargo-1.90.0/bin/cargo build -j 12 --target x86_64-unknown-linux-gnu --offline --profile release
```

Nor does setting `buildType = "release-lto"` - which returns a shell error in the `setup-hook`. This is why I've resigned to setting the environment variables per the recommendation on that cargo page.
