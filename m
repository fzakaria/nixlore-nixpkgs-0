From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vvenc: fix pkg-config paths
Date: Thu, 30 Jul 2026 11:25:36 +0000
Message-ID: <542209.rc3682274822@nixpkgs.nixlore.dev>
In-Reply-To: <542209.patch.e047165213f0@nixpkgs.nixlore.dev>
References: <542209@nixpkgs.nixlore.dev> <542209.patch.e047165213f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542209#discussion_r3682274822
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vv/vvenc/package.nix b/pkgs/by-name/vv/vvenc/package.nix
> @@ -44,6 +44,16 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace pkgconfig/libvvenc.pc.in \

Can you please try to upstream this?
