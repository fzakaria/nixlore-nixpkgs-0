From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems, bintools-wrapper: fix dynamic linker paths on musl
Date: Sat, 05 Dec 2026 02:56:54 +0000
Message-ID: <593146.rc4808638508@nixpkgs.nixlore.dev>
In-Reply-To: <593146.rc4805374640@nixpkgs.nixlore.dev>
References: <593146@nixpkgs.nixlore.dev> <593146.rc4805374640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593146#discussion_r4808638508
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -114,6 +114,8 @@ let
>    dynamicLinker =
>      if sharedLibraryLoader == null then
>        ""
> +    else if targetPlatform.libc == "musl" && targetPlatform.muslArch != null then

I don't think that would work. `libc.so` would work as `PT_INTERP`, but the basename of `dynamicLinker` is also used as the FHS loader name: `nix-ld` (`ldpath=/${libDir}/$(basename …)`), `nixos/ldso`, `stub-ld`, `nixos/tests/stub-ld`, and `ld-audit-search-mod`. With `libc.so`, these would create `/lib/libc.so`, while foreign musl binaries expect `/lib/ld-musl-$ARCH.so.1`. It would also change the `PT_INTERP` of every musl binary. Today the wrapper glob already resolves to `ld-musl-$ARCH.so.1`, and this PR just makes the eval-time value match it. So we still need the canonical name (and the arch mapping).
