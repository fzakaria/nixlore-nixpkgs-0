From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 1.23.2 -> 1.24.2
Date: Thu, 15 Oct 2026 11:19:23 +0000
Message-ID: <574084.rc4282299626@nixpkgs.nixlore.dev>
In-Reply-To: <574084.patch.913a51e7e0b0@nixpkgs.nixlore.dev>
References: <574084@nixpkgs.nixlore.dev> <574084.patch.913a51e7e0b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574084#discussion_r4282299626
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -256,10 +264,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> -    # Note that this is GNU sed, while Zed's bundle-mac uses BSD sed
> -    sed -i "s/package.metadata.bundle-stable/package.metadata.bundle/" Cargo.toml
> +    # Select the stable bundle and migrate its macOS keys to cargo-bundle 0.12's schema.
> +    substituteInPlace Cargo.toml \
> +      --replace-fail '[package.metadata.bundle-stable]' '[package.metadata.bundle]' \
> +      --replace-fail 'osx_minimum_system_version' 'osx.minimum_system_version' \
> +      --replace-fail 'osx_info_plist_exts' 'osx.info_plist_exts' \
> +      --replace-fail 'osx_url_schemes' 'osx.url_schemes'

I genuinely didn't know this is possible in TOML, but I have verified it and indeed

```toml
[foo]
bar.baz = 42
```

is the same as

```toml
[foo.bar]
baz = 42
```
