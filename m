From: "uuxyz" <uuxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dora-ssr: init at 1.9.2
Date: Sun, 06 Sep 2026 14:59:30 +0000
Message-ID: <559941.rc3944342556@nixpkgs.nixlore.dev>
In-Reply-To: <559941.rc3943721982@nixpkgs.nixlore.dev>
References: <559941@nixpkgs.nixlore.dev> <559941.rc3943721982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559941#discussion_r3944342556
X-GitHub-Login: uuxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dora-ssr/package.nix b/pkgs/by-name/do/dora-ssr/package.nix
> @@ -0,0 +1,219 @@
> [...]
> +    else
> +      throw "dora-ssr: unsupported host architecture";
> +
> +  bgfxArch = if stdenv.hostPlatform.isAarch64 then "arm64" else "x86_64";
> +  waGoArch = if stdenv.hostPlatform.isAarch64 then "arm64" else "amd64";
> +  waLibArch = if stdenv.hostPlatform.isAarch64 then "aarch64" else "amd64";
> +  rustTarget =
> +    if stdenv.hostPlatform.isAarch64 then "aarch64-unknown-linux-gnu" else "x86_64-unknown-linux-gnu";

Thanks. I simplified this using the Rust target provided by the Nixpkgs platform abstraction:

```nix
rustTarget = stdenv.hostPlatform.rust.rustcTargetSpec;
```

The [Nixpkgs Rust documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md#cross-compilation) documents deriving the Rust target from `stdenv.hostPlatform`, including adjustments for Rust's naming conventions.

This also avoids using `bgfxArch` here: bgfx uses `arm64`, while the corresponding Rust target uses `aarch64`.
