From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vanillatd: 0-unstable-2024-06-27 -> 0-unstable-2026-07-16; remove overrideable CMAKE_BUILD_TYPE; add passthru.updateScript; use 0-unstable-* version scheme
Date: Sat, 29 Aug 2026 22:13:28 +0000
Message-ID: <557836.rc3887816184@nixpkgs.nixlore.dev>
In-Reply-To: <557836.patch.1d39ccfe85b0@nixpkgs.nixlore.dev>
References: <557836@nixpkgs.nixlore.dev> <557836.patch.1d39ccfe85b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557836#discussion_r3887816184
X-GitHub-Login: tomodachi94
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

Should we pull this out? It looks like it's there because overriding CMAKE_BUILD_TYPE wasn't easy until `cmakeBuildType` became a thing.
