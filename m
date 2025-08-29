From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] signal-desktop: fix darwin build
Date: Fri, 29 Aug 2025 07:09:54 +0000
Message-ID: <438033.rc2309359716@nixpkgs.nixlore.dev>
In-Reply-To: <438033.rc2308659579@nixpkgs.nixlore.dev>
References: <438033@nixpkgs.nixlore.dev> <438033.rc2308659579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438033#discussion_r2309359716
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/signal-sqlcipher.nix b/pkgs/by-name/si/signal-desktop/signal-sqlcipher.nix
> @@ -71,6 +77,6 @@ stdenv.mkDerivation (finalAttrs: {
>        # deps/sqlcipher
>        bsd3
>      ];
> -    platforms = lib.platforms.linux;
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

doesn't matter IMO. not like all of this (electron, webrtc, ...) is "portable" to run on any unix system.
