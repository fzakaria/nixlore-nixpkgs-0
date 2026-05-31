From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] minizip-ng{-compat}: split compat, fixup cmake options, 4.1.0 -> 4.2.1, strictDeps, add kuflierl as maintainer
Date: Sun, 31 May 2026 11:15:28 +0000
Message-ID: <506086.rc3330119495@nixpkgs.nixlore.dev>
In-Reply-To: <506086.rc3329481122@nixpkgs.nixlore.dev>
References: <506086@nixpkgs.nixlore.dev> <506086.rc3329481122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506086#discussion_r3330119495
X-GitHub-Login: kuflierl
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

Alright, forget everything i said before. It seems i misunderstood strictDeps massively and my misunderstanding caused everything i said to be wrong. Using `checkInputs` fixes this.
