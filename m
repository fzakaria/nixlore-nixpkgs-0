From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copyq: 13.0.0 -> 15.0.0
Date: Wed, 22 Apr 2026 18:34:02 +0000
Message-ID: <507326.rc3126127715@nixpkgs.nixlore.dev>
In-Reply-To: <507326.patch.842819403d01@nixpkgs.nixlore.dev>
References: <507326@nixpkgs.nixlore.dev> <507326.patch.842819403d01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507326#discussion_r3126127715
X-GitHub-Login: dtomvan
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

nit: you could pass this to cmake so we don't have to rely on cc wrappers (https://cmake.org/cmake/help/latest/envvar/LDFLAGS.html)

(also: why `WITH_X11=FALSE` + `-lX11`, I haven't looked into it but it feels like those cancel each other out somehow...)

```suggestion
  env.LDFLAGS = "-lX11";
```
