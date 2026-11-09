From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlogi: 0.6.25 -> 0.9.0
Date: Mon, 09 Nov 2026 19:16:21 +0000
Message-ID: <583471.rc4516889212@nixpkgs.nixlore.dev>
In-Reply-To: <583471.patch.7b315b85d620@nixpkgs.nixlore.dev>
References: <583471@nixpkgs.nixlore.dev> <583471.patch.7b315b85d620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583471#discussion_r4516889212
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openlogi/package.nix b/pkgs/by-name/op/openlogi/package.nix
> @@ -91,60 +90,83 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>    + lib.optionalString stdenv.hostPlatform.isDarwin ''
> -    mv "$release_target/openlogi-gui" target/release/openlogi-gui
> +    mv "$release_target/openlogi-desktop" target/release/openlogi-desktop
>  
> -    pushd crates/openlogi-gui
> +    pushd crates/openlogi-desktop
>      export CARGO_BUNDLE_SKIP_BUILD=true
>      app_path=$(cargo bundle --release | xargs)

```suggestion
    app_path=$(cargo bundle --release --format osx | xargs)
```
