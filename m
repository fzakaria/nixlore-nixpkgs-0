From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] execline: prepend target triple to pkg-config calls when cross
Date: Sat, 14 Nov 2026 20:34:05 +0000
Message-ID: <560025.rc4575537702@nixpkgs.nixlore.dev>
In-Reply-To: <560025.patch.c81b22d732dd@nixpkgs.nixlore.dev>
References: <560025@nixpkgs.nixlore.dev> <560025.patch.c81b22d732dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560025#discussion_r4575537702
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/skaware-packages/build-skaware-package.nix b/pkgs/development/skaware-packages/build-skaware-package.nix
> @@ -90,7 +90,7 @@ lib.extendMkDerivation {
>            "--with-sysdep-devurandom=yes"
>            (if stdenv.hostPlatform.isDarwin then "--disable-shared" else "--enable-shared")
>            # Use pkg-config
> -          "--with-pkgconfig=pkg-config"
> +          "--with-pkgconfig=${stdenv.cc.targetPrefix}pkg-config"

not sure whether you can use shell var expansion here, but you can also use `appendToVar configureFlags …` in preConfigure.
