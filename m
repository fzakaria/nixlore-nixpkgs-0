From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] direvent: Fix on Darwin
Date: Tue, 11 Aug 2026 20:56:44 +0000
Message-ID: <523471.rc3761655739@nixpkgs.nixlore.dev>
In-Reply-To: <523471.patch.2993c6d9a381@nixpkgs.nixlore.dev>
References: <523471@nixpkgs.nixlore.dev> <523471.patch.2993c6d9a381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523471#discussion_r3761655739
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/direvent/package.nix b/pkgs/by-name/di/direvent/package.nix
> @@ -13,6 +16,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    };
>  
> +  patches = lib.optionals stdenv.hostPlatform.isDarwin [
> +    ./fix-darwin.patch
> +    ./use-nonosleep-if-clock-nanosleep-not-available.patch
> +  ];
> +
> +  # These are needed because the nanosleep patch about modifies configure.ac

Perhaps `autoreconfHook` could work?
