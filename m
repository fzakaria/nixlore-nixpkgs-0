From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strawberry: remove libgpod dependency/feature
Date: Fri, 18 Jul 2025 15:53:18 +0000
Message-ID: <426403.rc2216386731@nixpkgs.nixlore.dev>
In-Reply-To: <426403.patch.e5b653435f65@nixpkgs.nixlore.dev>
References: <426403@nixpkgs.nixlore.dev> <426403.patch.e5b653435f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426403#discussion_r2216386731
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/strawberry/default.nix b/pkgs/applications/audio/strawberry/default.nix
> @@ -103,10 +102,12 @@ stdenv.mkDerivation rec {
> [...]
>        wrapQtAppsHook
>      ]
> -    ++ optionals stdenv.hostPlatform.isLinux [
> +    ++ lib.optionals stdenv.hostPlatform.isLinux [
>        util-linux
>      ];
>  
> +  cmakeFlags = [ "-DENABLE_GPOD=${lib.boolToString withlibgpod}" ];

we still need to pass "ENABLE_GPOD" but please use `lib.cmakeBool`.
