From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifupdown-ng: unstable-2025-09-12 -> 0.13.0, fix dependencies and check
Date: Mon, 29 Jun 2026 19:55:29 +0000
Message-ID: <536753.rc3494355391@nixpkgs.nixlore.dev>
In-Reply-To: <536753.patch.7504f4841890@nixpkgs.nixlore.dev>
References: <536753@nixpkgs.nixlore.dev> <536753.patch.7504f4841890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536753#discussion_r3494355391
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/if/ifupdown-ng/package.nix b/pkgs/by-name/if/ifupdown-ng/package.nix
> @@ -60,6 +98,24 @@ stdenv.mkDerivation {
> [...]
> +    iproute2
> +    which
> +    atf
> +    kyua
> +  ];
> +
> +  preCheck = ''
> +    substituteInPlace tests/linux/dhcp_test \

This should also be done in postPatch
