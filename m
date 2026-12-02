From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anthy: 9100h -> 1.0.0.20260213
Date: Wed, 02 Dec 2026 22:17:53 +0000
Message-ID: <549008.rc4776889644@nixpkgs.nixlore.dev>
In-Reply-To: <549008.patch.1765e9152a6b@nixpkgs.nixlore.dev>
References: <549008@nixpkgs.nixlore.dev> <549008.patch.1765e9152a6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549008#discussion_r4776889644
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anthy-unicode/package.nix b/pkgs/by-name/an/anthy-unicode/package.nix
> @@ -43,14 +20,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    autoconf
> +    automake
> +    libtool
> +  ];
> +
> +  configurePhase = ''
> +    ./autogen.sh --prefix="$out"
> +  '';

```suggestion
  nativeBuildInputs = [
    autoreconfHook
  ];
```
