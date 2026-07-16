From: "jfroche" <jfroche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geographiclib: fix multi-output CMake import prefix
Date: Thu, 16 Jul 2026 15:09:14 +0000
Message-ID: <542288.rc3596633452@nixpkgs.nixlore.dev>
In-Reply-To: <542288.rc3596278518@nixpkgs.nixlore.dev>
References: <542288@nixpkgs.nixlore.dev> <542288.rc3596278518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542288#discussion_r3596633452
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geographiclib/package.nix b/pkgs/by-name/ge/geographiclib/package.nix
> @@ -33,6 +32,35 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
>    ];
>  
> +  passthru.tests.cmake-consumer = stdenv.mkDerivation {

What do you think about `testers.hasCmakeConfigModules` instead ? Relying on one other downstream package (`supercell-wx`) isn't that great either.
