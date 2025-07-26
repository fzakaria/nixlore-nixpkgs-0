From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tic-80: add support for darwin
Date: Sat, 26 Jul 2025 19:06:44 +0000
Message-ID: <428665.rc2233185725@nixpkgs.nixlore.dev>
In-Reply-To: <428665.patch.e9e5d9c6c5f7@nixpkgs.nixlore.dev>
References: <428665@nixpkgs.nixlore.dev> <428665.patch.e9e5d9c6c5f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428665#discussion_r2233185725
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tic-80/package.nix b/pkgs/by-name/ti/tic-80/package.nix
> @@ -73,6 +73,15 @@ stdenv.mkDerivation {
>        "BUILD_WITH_ALL"
>      ]);
>  
> +  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''

1. Should this be `installPhase` instead of `postInstall`, since the main `installPhase` currently does nothing on macOS? I started to do it that way, but other packages seemed to use `postInstall`, so I ended up going with that.
2. Should I use `if stdenv.hostPlatform.isDarwin then ''[…]'' else null` instead, to avoid unnecessary rebuilds on Linux?
