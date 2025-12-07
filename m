From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hp-unified-linux-driver: init at 1.00.39.12_00.15
Date: Sun, 07 Dec 2025 19:15:32 +0000
Message-ID: <468537.rc2596533018@nixpkgs.nixlore.dev>
In-Reply-To: <468537.rc2596204840@nixpkgs.nixlore.dev>
References: <468537@nixpkgs.nixlore.dev> <468537.rc2596204840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468537#discussion_r2596533018
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hp/hp-unified-linux-driver/package.nix b/pkgs/by-name/hp/hp-unified-linux-driver/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +  fetchurl,
> +  patchPpdFilesHook,
> +  patchelfUnstable,
> +}:
> +
> +let
> +  version = "1.00.39.12_00.15";
> +  installationPath = if stdenv.hostPlatform.system == "x86_64-linux" then "x86_64" else "i386";

You're doing fine (probably much better than I did with my first contribution), don't worry!

Unfortunatelly, I only have `x86_64-linux` hardware, and cross-compiling isn't my domain of expertise.

I tried building `pkgsCross.aarch64-multiplatform.hp-unified-linux-driver`.  As far as I understand it, this should cross-compile your package for `aarch64`.  Sadly, it failed.  Also sadly, I can't really tell you why it fails or whether that failure means anything.

Here's what I know about cross-compiling (I hope it helps ... maybe it doesn't ... nixpkgs manual should also help): Usually, adding packages to `nativeBuildInputs` or to `buildInputs` or others makes the stdenv select the correct platform by itself (e.g. cross-building an `aarch64` package on a `x86_64-linux` platform causes `nativeBuildInputs` to pick `x86_64-linux` packages and `buildInputs` to pick `aarch64` packages).  Here, however, a lot of packages are injected via string interpolation (`patchelfUnstable`, or `libPath`).  I think I have seen that it is still possible to pick the proper architectures in such cases, but I don't exactly know how to do it.

In any case, it would be good to restrict `meta.platforms` to those that are supported here.  Also, while support for all architectures would be good, I think `x86_64-linux` is much better than nothing.

Thanks again for your contribution!
