From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zenoh-c: fix CMake export, zenoh-cpp: fix CMake export
Date: Fri, 14 Aug 2026 21:06:51 +0000
Message-ID: <552603.rc3787163674@nixpkgs.nixlore.dev>
In-Reply-To: <552603.rc3787109816@nixpkgs.nixlore.dev>
References: <552603@nixpkgs.nixlore.dev> <552603.rc3787109816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552603#discussion_r3787163674
X-GitHub-Login: nim65s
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

omg yes thanks.

iiuc, this line define which one is the default between .a and .so:
```cmake
if (BUILD_SHARED_LIBS)
	add_library(zenohc::lib ALIAS zenohc_shared)
else()
	add_library(zenohc::lib ALIAS zenohc_static)
endif()
