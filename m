From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: allow cross compilation of rhash using mingw32
Date: Thu, 31 Jul 2025 22:51:37 +0000
Message-ID: <426028.rc2246530420@nixpkgs.nixlore.dev>
In-Reply-To: <426028.patch.34c065c9dc79@nixpkgs.nixlore.dev>
References: <426028@nixpkgs.nixlore.dev> <426028.patch.34c065c9dc79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426028#discussion_r2246530420
X-GitHub-Login: Ericson2314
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

Any way we can make the patch unconditional? We prefer unconditional patches.
