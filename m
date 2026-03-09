From: "xinyangli" <xinyangli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rsshub: 0-unstable-2025-11-28 -> 0-unstable-2026-03-03
Date: Mon, 09 Mar 2026 09:55:26 +0000
Message-ID: <494785.rc2904373210@nixpkgs.nixlore.dev>
In-Reply-To: <494785.patch.e636ec423b22@nixpkgs.nixlore.dev>
References: <494785@nixpkgs.nixlore.dev> <494785.patch.e636ec423b22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494785#discussion_r2904373210
X-GitHub-Login: xinyangli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rsshub/package.nix b/pkgs/by-name/rs/rsshub/package.nix
> @@ -2,48 +2,52 @@
> [...]
>    ];
>  
>    buildPhase = ''
>      runHook preBuild
> -    pnpm build
> +    # First build route metadata using directoryImport (avoids executing
> +    # module-level code that would trigger network requests)
> +    BUILD_ROUTES_MODE=1 pnpm run build:routes

Is this environment variable effective now? The new patch substituting the postPatch script might be missing at the moment.

It's working right now, so I don't think that patch is needed at all?
