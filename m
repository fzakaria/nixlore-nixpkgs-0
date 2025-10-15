From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davix: 0.8.7 -> 0.8.10
Date: Wed, 15 Oct 2025 17:34:27 +0000
Message-ID: <450957.rc2433436920@nixpkgs.nixlore.dev>
In-Reply-To: <450957.rc2425182617@nixpkgs.nixlore.dev>
References: <450957@nixpkgs.nixlore.dev> <450957.rc2425182617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450957#discussion_r2433436920
X-GitHub-Login: guitargeek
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

Yes, that makes sense. I have updated the gfal2 package file so patch the source code. Although this is quite verbose, because gfal2 sets the minimum CMake version in every file in the repo :slightly_smiling_face:
