From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] minizip-ng{-compat}: split compat, fixup cmake options, 4.1.0 -> 4.2.1, strictDeps, add kuflierl as maintainer
Date: Sun, 31 May 2026 05:22:09 +0000
Message-ID: <506086.rc3329750492@nixpkgs.nixlore.dev>
In-Reply-To: <506086.rc3329481122@nixpkgs.nixlore.dev>
References: <506086@nixpkgs.nixlore.dev> <506086.rc3329481122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506086#discussion_r3329750492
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

Sounds like the ideal fix would involve patching CMakeLists then, to remove the check?

> The problem is that cmake is already checking the existence at config time so I needed to add that.

Are you saying that `nativeCheckInputs` inputs aren't available until the checkPhase? That's not my understanding, but I could be wrong.

If so, a better workaround would be to move `gtest` to `nativeBuildInputs = optionals finalAttrs.doCheck [ gtest ]`, with a comment explaining why `nativeCheckInputs` isn't used.

Either way, we should not have `gtest` in (non-native) `buildInputs` unless it is also needs to be installed for use at runtime.
