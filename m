From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davix: 0.8.7 -> 0.8.10
Date: Mon, 13 Oct 2025 11:09:37 +0000
Message-ID: <450957.rc2425989201@nixpkgs.nixlore.dev>
In-Reply-To: <450957.rc2425182617@nixpkgs.nixlore.dev>
References: <450957@nixpkgs.nixlore.dev> <450957.rc2425182617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450957#discussion_r2425989201
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gf/gfal2/package.nix b/pkgs/by-name/gf/gfal2/package.nix
> @@ -123,7 +123,8 @@ stdenv.mkDerivation (finalAttrs: {
>      ]
>      ++ lib.optionals finalAttrs.passthru.enablePluginStatus.xrootd [
>        "-DXROOTD_INCLUDE_DIR=${xrootd.dev}/include/xrootd"
> -    ];
> +    ]
> +    ++ [ "-DCMAKE_POLICY_VERSION_MINIMUM=3.5" ];

That is because the gfal2 upstream has not patched it. We are uncertain whether they would like to support CMake >=3.5 or CMake < 4.0.

As a workaround, a CMake variable cache entry added via `cmakeFlags` seems lighter than maintaining a local patch.
