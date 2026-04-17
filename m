From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openems: fix build with boost 1.89
Date: Fri, 17 Apr 2026 14:04:11 +0000
Message-ID: <510866.rc3100874600@nixpkgs.nixlore.dev>
In-Reply-To: <510866.patch.04a36b6fe21c@nixpkgs.nixlore.dev>
References: <510866@nixpkgs.nixlore.dev> <510866.patch.04a36b6fe21c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510866#discussion_r3100874600
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openems/package.nix b/pkgs/by-name/op/openems/package.nix
> @@ -44,6 +44,8 @@ stdenv.mkDerivation (finalAttrs: {
>        url = "https://github.com/thliebig/openEMS/commit/e02e2a8414355482145240e4c2b2464d7a26dd9e.patch";
>        hash = "sha256-y3pvim/8XUKF5k7shj0D+8P6tdfSZ3E/gxTogbRtxdo=";
>      })
> +    # boost 1.89 removed the boost_system stub library
> +    ./boost-1.89.patch

Not a blocker, but since this is a trivial change, we can simply `substituteInPlace`.
