From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Thu, 03 Dec 2026 21:12:09 +0000
Message-ID: <591060.rc4791560383@nixpkgs.nixlore.dev>
In-Reply-To: <591060.rc4786450475@nixpkgs.nixlore.dev>
References: <591060@nixpkgs.nixlore.dev> <591060.rc4786450475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591060#discussion_r4791560383
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/boot.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/boot.nix
> @@ -0,0 +1,81 @@
> [...]
> +  tree,
> +  stage3,
> +}:
> +
> +let
> +  files = "${ghc-bootstrap-src}/ghc622";
> +  nonPie = {
> +    NIX_CFLAGS_COMPILE = "-fno-pie";

The chain was built and verified non-PIE, and the patched runtime puts its heap at a fixed address, 0x500000000, picked to sit between a non-PIE executable with its C heap and the mmap area (ghc-bootstrap's `0003-mblock-map-window.patch`, see [D50](https://github.com/andreabedini/ghc-bootstrap/blob/436cc10129a2119a9de1389bcdbdae02fb7ed7fb/DECISIONS.md#d50--rts-patch-0003-the-megablock-map-gets-a-fixed-base-and-a-window)).  PIE might work with that window too, but nobody has tested it.

Our compilers default to PIE, and since the `pie` hardening flag is gone, the release notes say to pass `-no-pie` instead.  The wrapped ghc runs gcc itself for `.hc` files and links, so the flags go through the cc wrapper's variables.  I've added this to the comment above `nonPie`.
