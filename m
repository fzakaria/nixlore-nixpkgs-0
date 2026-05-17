From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailspring: build from source, 1.21.1 -> 1.22.0
Date: Sun, 17 May 2026 00:19:09 +0000
Message-ID: <521117.rc3253777732@nixpkgs.nixlore.dev>
In-Reply-To: <521117.patch.a24a4dcc9789@nixpkgs.nixlore.dev>
References: <521117@nixpkgs.nixlore.dev> <521117.patch.a24a4dcc9789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521117#discussion_r3253777732
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mailspring/libetpan.nix b/pkgs/by-name/ma/mailspring/libetpan.nix
> @@ -0,0 +1,41 @@
> [...]
> +    "--with-openssl=${openssl.dev}"
> +  ];
> +
> +  # Prevent GCC 14 from treating pointer type mismatches as fatal build errors
> +  env.NIX_CFLAGS_COMPILE = toString [
> +    "-std=gnu17"
> +    "-Wno-error=incompatible-pointer-types"
> +  ];

We should add at least a minimal meta here
