From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] viber: 23.2.0.3 -> 24.9.0.3
Date: Thu, 09 Oct 2025 10:08:26 +0000
Message-ID: <438633.rc2416257146@nixpkgs.nixlore.dev>
In-Reply-To: <438633.rc2415638572@nixpkgs.nixlore.dev>
References: <438633@nixpkgs.nixlore.dev> <438633.rc2415638572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438633#discussion_r2416257146
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/tslib/package.nix b/pkgs/by-name/ts/tslib/package.nix
> @@ -19,6 +19,8 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    nativeBuildInputs = [ cmake ];
>  
> +  cmakeFlags = [ (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5") ];

I think this is like the *least preferred* way of resolving CMake 4 build issues. Could we please submit a patch to upstream, or check if other distros already have a patch for this?

Ref: https://github.com/NixOS/nixpkgs/issues/445447
