From: "Philipp-M" <Philipp-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LAStools: 2.0.3 -> 2.0.3-unstable-2025-09-15 and fix build with cmake 4
Date: Fri, 10 Oct 2025 16:16:49 +0000
Message-ID: <450710.rc2421084747@nixpkgs.nixlore.dev>
In-Reply-To: <450710.rc2420958192@nixpkgs.nixlore.dev>
References: <450710@nixpkgs.nixlore.dev> <450710.rc2420958192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450710#discussion_r2421084747
X-GitHub-Login: Philipp-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/LAStools/package.nix b/pkgs/by-name/la/LAStools/package.nix
> @@ -30,6 +30,8 @@ stdenv.mkDerivation rec {
>      cmake
>    ];
>  
> +  cmakeFlags = [ (lib.strings.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5") ];

Thanks for the hint, I just updated to current git master, which seems to have included the relevant line. Annoying issue...
