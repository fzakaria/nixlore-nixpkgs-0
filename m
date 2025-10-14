From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davix: 0.8.7 -> 0.8.10
Date: Tue, 14 Oct 2025 23:59:05 +0000
Message-ID: <450957.rc2430781962@nixpkgs.nixlore.dev>
In-Reply-To: <450957.rc2425182617@nixpkgs.nixlore.dev>
References: <450957@nixpkgs.nixlore.dev> <450957.rc2425182617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450957#discussion_r2430781962
X-GitHub-Login: khaneliman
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

The tracking [issue](https://github.com/NixOS/nixpkgs/issues/445447) recommends a manual patch over the cmakeFlag approach so that we can know when upstream changes their cmake version support.
