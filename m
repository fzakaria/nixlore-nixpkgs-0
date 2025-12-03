From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v4l-utils: make BPF support optional
Date: Wed, 03 Dec 2025 05:08:02 +0000
Message-ID: <467296.rc2583637326@nixpkgs.nixlore.dev>
In-Reply-To: <467296.patch.efaa95e24574@nixpkgs.nixlore.dev>
References: <467296@nixpkgs.nixlore.dev> <467296.patch.efaa95e24574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467296#discussion_r2583637326
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/v4/v4l-utils/package.nix b/pkgs/by-name/v4/v4l-utils/package.nix
> @@ -62,14 +64,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    (lib.mesonEnable "bpf" withBPF)
>      (lib.mesonOption "udevdir" "${placeholder "out"}/lib/udev")
>    ]
>    ++ lib.optionals stdenv.hostPlatform.isGnu [
>      (lib.mesonOption "gconvsysdir" "${glibc.out}/lib/gconv")
> -  ]
> -  ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
> -    # BPF support fail to cross compile, unable to find `linux/lirc.h`

@avnik I can't reproduce this failure using `pkgsCross.aarch64-multiplatform.v4l-utils` on x86_64-linux. See https://github.com/NixOS/nixpkgs/pull/429900 for the PR that made this conditional on non-cross.
