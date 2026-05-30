From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] minizip-ng{-compat}: split compat, fixup cmake options, 4.1.0 -> 4.2.1, strictDeps, add kuflierl as maintainer
Date: Sat, 30 May 2026 23:54:37 +0000
Message-ID: <506086.rc3329481122@nixpkgs.nixlore.dev>
In-Reply-To: <506086.patch.edcd4f4efbd6@nixpkgs.nixlore.dev>
References: <506086@nixpkgs.nixlore.dev> <506086.patch.edcd4f4efbd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506086#discussion_r3329481122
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

This is unusual. Why are you adding the "native" (build-time only) inputs to the build+install inputs?

`nativeCheckInputs` is automatically added to the derivation build-closure when `doCheck` is enabled, we don't need to do anything to achieve that.

The checkPhase only runs during the package-build, so there should be no reason to include checkPhase inputs in the install-closure (`buildInputs`).

Also, the only `nativeCheckInputs` I see are `gtest`.
