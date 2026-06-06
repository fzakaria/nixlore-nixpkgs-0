From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] murmure: init at 1.9.0
Date: Sat, 06 Jun 2026 10:35:12 +0000
Message-ID: <455882.rc3367151539@nixpkgs.nixlore.dev>
In-Reply-To: <455882.rc3365513957@nixpkgs.nixlore.dev>
References: <455882@nixpkgs.nixlore.dev> <455882.rc3365513957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455882#discussion_r3367151539
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/murmure/package.nix b/pkgs/by-name/mu/murmure/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    substituteInPlace $cargoDepsCopy/source-registry-0/libappindicator-sys-*/src/lib.rs \
> +      --replace-fail \
> +        "libayatana-appindicator3.so.1" \
> +        "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1" \
> +      --replace-fail \
> +        "libappindicator3.so.1" \
> +        "${libappindicator-gtk3}/lib/libappindicator3.so.1"

Indeed, removed.
We still need `libappindicator-gtk3` in `buildInputs` though, otherwise the build fails with
```
    Finished `release` profile [optimized] target(s) in 4m 30s
       Built application at: /build/source/target/x86_64-unknown-linux-gnu/release/murmure

thread 'main' (1881) panicked at crates/tauri-cli/src/interface/rust.rs:1705:17:
Can't detect any appindicator library
```
