From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v4l-utils: make BPF support optional
Date: Wed, 03 Dec 2025 22:32:29 +0000
Message-ID: <467296.rc2586822190@nixpkgs.nixlore.dev>
In-Reply-To: <467296.rc2583637326@nixpkgs.nixlore.dev>
References: <467296@nixpkgs.nixlore.dev> <467296.rc2583637326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467296#discussion_r2586822190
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

I'm re-enabling BPF support in https://github.com/NixOS/nixpkgs/pull/467632.
