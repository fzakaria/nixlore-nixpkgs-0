From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vanillatd: 0-unstable-2024-06-27 -> 0-unstable-2026-07-16; remove overrideable CMAKE_BUILD_TYPE; add passthru.updateScript; use 0-unstable-* version scheme
Date: Sun, 30 Aug 2026 06:13:32 +0000
Message-ID: <557836.rc3888628522@nixpkgs.nixlore.dev>
In-Reply-To: <557836.rc3887816184@nixpkgs.nixlore.dev>
References: <557836@nixpkgs.nixlore.dev> <557836.rc3887816184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557836#discussion_r3888628522
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vanillatd/package.nix b/pkgs/by-name/va/vanillatd/package.nix
> @@ -64,12 +63,14 @@ stdenv.mkDerivation (finalAttrs: {
>      copyDesktopItems
>    ];
>  
> +  # FIXME: does this need to be exposed? Only making this overridable via overrideAttrs seems appropriate
> +  cmakeBuildType = CMAKE_BUILD_TYPE;

considering the flag was previously just misleading (doing nothing), i am happy to to remove the override interface for it. While it does now technically work, `vanillatd.override { CMAKE_BUILD_TYPE = "debug"; }` and `vanillatd.overrideAttrs { cmakeBuildType = "debug"; }` is very similar in effort, and not that much harder to discover.
