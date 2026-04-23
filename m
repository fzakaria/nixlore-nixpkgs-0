From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copyq: 13.0.0 -> 15.0.0
Date: Thu, 23 Apr 2026 05:49:51 +0000
Message-ID: <507326.rc3128603971@nixpkgs.nixlore.dev>
In-Reply-To: <507326.rc3126127715@nixpkgs.nixlore.dev>
References: <507326@nixpkgs.nixlore.dev> <507326.rc3126127715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507326#discussion_r3128603971
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/copyq/package.nix b/pkgs/by-name/co/copyq/package.nix
> @@ -37,27 +38,27 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  patches = [
> -    # https://github.com/hluk/CopyQ/pull/3268
> -    (fetchpatch2 {
> -      url = "https://github.com/hluk/CopyQ/commit/103903593c37c9db5406d276e0097fbf18d2a8c4.patch?full_index=1";
> -      hash = "sha256-zywE6ntMw+WvTyilXwvd4lfQRAAB9R/AGpwtwwPFZZE=";
> -    })
> -  ];
> +  NIX_LDFLAGS = "-lX11";

Actually, reading through upstream's `CMakeLists` again, I realise we don't need any X11 `cmakeFlags`/`LDFLAGS` here. `find_package(X11)` in upstream's `platform.cmake` auto-detects X11 via our `libx11` build input, and `WITH_X11` defaults to `ON` inside `x11platform.cmake`.
