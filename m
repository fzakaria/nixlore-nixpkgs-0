From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: 0.60.0 -> 0.60.3
Date: Tue, 24 Feb 2026 18:03:16 +0000
Message-ID: <488091.rc2848757587@nixpkgs.nixlore.dev>
In-Reply-To: <488091.rc2848755616@nixpkgs.nixlore.dev>
References: <488091@nixpkgs.nixlore.dev> <488091.rc2848755616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488091#discussion_r2848757587
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidrome/package.nix b/pkgs/by-name/na/navidrome/package.nix
> @@ -66,6 +66,9 @@ buildGoModule (finalAttrs: {
>  
>    env = lib.optionalAttrs stdenv.cc.isGNU {
>      CGO_CFLAGS = toString [ "-Wno-return-local-addr" ];
> +    # Workaround for https://github.com/golang/go/issues/77387
> +    # Remove when go1.25.8 has been merged into release-25.11

This isn't specific to 25.11, nixos-unstable is currently at go 1.25.7.
