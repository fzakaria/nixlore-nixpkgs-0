From: "vypxl" <vypxl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: allow cross compilation of rhash using mingw32
Date: Fri, 01 Aug 2025 09:00:11 +0000
Message-ID: <426028.rc2247382825@nixpkgs.nixlore.dev>
In-Reply-To: <426028.rc2246530420@nixpkgs.nixlore.dev>
References: <426028@nixpkgs.nixlore.dev> <426028.rc2246530420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426028#discussion_r2247382825
X-GitHub-Login: vypxl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rh/rhash/package.nix b/pkgs/by-name/rh/rhash/package.nix
> @@ -18,10 +18,13 @@ stdenv.mkDerivation rec {
> [...]
> -  ];
> +  patches =
> +    [
> +      ./dont-fail-ln.patch
> +    ]
> +    ++ lib.optionals (!stdenv.hostPlatform.isWindows) [
> +      ./do-link-so.patch
> +    ];

This patch enables unconditional creation of the .so link, which breaks windows build. We use this patch for cross compilation. 

I do not know why this patch exists for normal builds, but I didn't want to just remove it.
