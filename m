From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LAStools: 2.0.3 -> 2.0.3-unstable-2025-09-15 and fix build with cmake 4
Date: Fri, 10 Oct 2025 15:50:29 +0000
Message-ID: <450710.rc2420958192@nixpkgs.nixlore.dev>
In-Reply-To: <450710.patch.8f7a3ecc57b7@nixpkgs.nixlore.dev>
References: <450710@nixpkgs.nixlore.dev> <450710.patch.8f7a3ecc57b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450710#discussion_r2420958192
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/LAStools/package.nix b/pkgs/by-name/la/LAStools/package.nix
> @@ -30,6 +30,8 @@ stdenv.mkDerivation rec {
>      cmake
>    ];
>  
> +  cmakeFlags = [ (lib.strings.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5") ];

Patching is preferrable, if I understand things correctly, because it will start to fail when upstream updates their minimum cmake version. See [this longer explanation in the tracking issue](https://github.com/NixOS/nixpkgs/issues/445447#issuecomment-3379658679)
