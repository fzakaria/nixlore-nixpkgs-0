From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] swift: 6.3.3 -> 6.4.0
Date: Sat, 17 Oct 2026 18:06:34 +0000
Message-ID: <574002.rc4303858520@nixpkgs.nixlore.dev>
In-Reply-To: <574002.patch.eab89e7c58f3@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev> <574002.patch.eab89e7c58f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002#discussion_r4303858520
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-crypto/files/SwiftCryptoConfig.cmake b/pkgs/development/compilers/swift/by-name/sw/swift-crypto/files/SwiftCryptoConfig.cmake
> @@ -1,5 +1,7 @@
> -add_library(Crypto @buildType@ IMPORTED)
> -set_target_properties(Crypto PROPERTIES
> -    IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}Crypto${CMAKE_@buildType@_LIBRARY_SUFFIX}"
> -    INTERFACE_INCLUDE_DIRECTORIES "@include@/lib/swift/@swiftPlatform@;@include@/lib/swift_static/@swiftPlatform@"
> -)
> +if (NOT TARGET ${Crypto})

-> `if (NOT TARGET Crypto)`
