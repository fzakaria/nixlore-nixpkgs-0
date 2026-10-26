From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readest: update to 0.12.20, switch Linux builds to CEF and fix URI handling
Date: Mon, 26 Oct 2026 07:27:01 +0000
Message-ID: <574874.rc4374843571@nixpkgs.nixlore.dev>
In-Reply-To: <574874.patch.9c5bb14217a1@nixpkgs.nixlore.dev>
References: <574874@nixpkgs.nixlore.dev> <574874.patch.9c5bb14217a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574874#discussion_r4374843571
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
> @@ -92,69 +69,154 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    chmod -R +w .
> +
> +    # Select upstream's CEF lockfile and matching Tauri/Cargo overrides.
> +    cp "$sourceRoot/../../Cargo.cef.lock" \
> +         "$sourceRoot/../../Cargo.lock"
> +
> +    cp "$sourceRoot/src-tauri/.cargo/cef.toml" \
> +      "$sourceRoot/src-tauri/.cargo/config.toml"

**style(non-blocking):** align quotes for readability

```suggestion
    cp "$sourceRoot/src-tauri/.cargo/cef.toml" \
       "$sourceRoot/src-tauri/.cargo/config.toml"
```
