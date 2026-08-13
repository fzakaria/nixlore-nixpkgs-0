From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rufin: 0.12.5 -> 0.13.0
Date: Thu, 13 Aug 2026 19:25:38 +0000
Message-ID: <551447.rc3778453657@nixpkgs.nixlore.dev>
In-Reply-To: <551447.patch.9a304a688548@nixpkgs.nixlore.dev>
References: <551447@nixpkgs.nixlore.dev> <551447.patch.9a304a688548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551447#discussion_r3778453657
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rufin/package.nix b/pkgs/by-name/ru/rufin/package.nix
> @@ -52,46 +52,35 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    if [ -z "$rufin_binary" ] || [ -z "$xtask_binary" ]; then
> +      echo "The Rufin or xtask build output is missing." >&2
> +      exit 1
> +    fi
> +    "$xtask_binary" install linux \
> +      --binary "$rufin_binary" \
> +      --destdir "$out" \
> +      --prefix /

This is incorrect in a cross-environment unfortunately. Whether that matters or not is up to you though. 

If someone ran `pkgsCross.aarch64-multiplatform.rufin` on an x86-64 machine, the `xtask` crate would be built for `aarch64` and unable to be executed on the build machine. This is because `rustc` is in the `nativeBuildInputs` attribute which is `build->host`, meaning any compiler in `nativeBuildInputs` runs on the build machine, and compiles for the host machine. 

But since Rust always need to be able to build for the build machine due to build scripts and proc macros, you can target it manually. 

The way I would do it is something like:

```suggestion
];

doCheck = false;

  installPhase = ''
    runHook preInstall
    
    rufin_binary="$(find target -type f -path "*/$cargoBuildType/rufin" -perm -0100 -print -quit)"
    cargo run -p xtask --target ${stdenv.buildPlatform.rust.rustcTarget} -- install linux \
      --binary "$rufin_binary" \
      --destdir "$out" \
      --prefix /
```
