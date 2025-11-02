From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] surge-XT: fix build; add build options, mrtnvgr to maintainers; no with lib; in meta
Date: Sun, 02 Nov 2025 16:39:09 +0000
Message-ID: <455919.rc2484898051@nixpkgs.nixlore.dev>
In-Reply-To: <455919.patch.67e64ebc5d7a@nixpkgs.nixlore.dev>
References: <455919@nixpkgs.nixlore.dev> <455919.patch.67e64ebc5d7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455919#discussion_r2484898051
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surge-XT/package.nix b/pkgs/by-name/su/surge-XT/package.nix
> @@ -75,11 +75,6 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.cmakeBool "SURGE_BUILD_CLAP" buildCLAP)
>    ];
>  
> -  CXXFLAGS = [
> -    # GCC 13: error: 'uint32_t' has not been declared
> -    "-include cstdint"
> -  ];
> -

I'd put this removal in the commit that fixes the build with the cmake substitutions.
