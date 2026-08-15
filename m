From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zenoh-c: fix CMake export, zenoh-cpp: fix CMake export
Date: Sat, 15 Aug 2026 09:56:25 +0000
Message-ID: <552603.rc3789118278@nixpkgs.nixlore.dev>
In-Reply-To: <552603.rc3787109816@nixpkgs.nixlore.dev>
References: <552603@nixpkgs.nixlore.dev> <552603.rc3787109816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552603#discussion_r3789118278
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zenoh-c/package.nix b/pkgs/by-name/ze/zenoh-c/package.nix
> @@ -31,18 +31,33 @@ stdenv.mkDerivation rec {
>      "dev"
>    ];
>  
> +  cmakeFlags = [
> +    (lib.cmakeBool "BUILD_SHARED_LIBS" stdenv.hostPlatform.isStatic)

When I tried, it always produced shared and static, irrespective of what `BUILD_SHARED_LIBS` was set to. Let's assume this gets fixed upstream.
