From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] minizip-ng{-compat}: split compat, fixup cmake options, 4.1.0 -> 4.2.1, strictDeps, add kuflierl as maintainer
Date: Sun, 31 May 2026 11:01:27 +0000
Message-ID: <506086.rc3330090623@nixpkgs.nixlore.dev>
In-Reply-To: <506086.rc3329481122@nixpkgs.nixlore.dev>
References: <506086@nixpkgs.nixlore.dev> <506086.rc3329481122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506086#discussion_r3330090623
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minizip-ng/package.nix b/pkgs/by-name/mi/minizip-ng/package.nix
> @@ -10,71 +10,64 @@
> [...]
>      zlib
>      bzip2
>      xz
>      zstd
>      openssl
> -  ];
> +  ]
> +  ++ lib.optionals finalAttrs.doCheck finalAttrs.nativeCheckInputs;

> Since it isn't installed i could put it in `nativeBuildInputs`.

Yeah. `nativeBuildInputs` and `nativeCheckInputs` are essentially the same thing. The only difference\* is that `nativeCheckInputs` is conditional on `doCheck`.

_\* and the strictDeps ordering you observed, I guess._
