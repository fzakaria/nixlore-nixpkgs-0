From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Tue, 01 Sep 2026 11:23:36 +0000
Message-ID: <557896.rc3903596768@nixpkgs.nixlore.dev>
In-Reply-To: <557896.rc3900785122@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.rc3900785122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r3903596768
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-foundation/files/SwiftFoundationConfig.cmake b/pkgs/development/compilers/swift/by-name/sw/swift-foundation/files/SwiftFoundationConfig.cmake
> @@ -0,0 +1,23 @@
> [...]
> +add_library(FoundationInternationalization @buildType@ IMPORTED)
> +set_target_properties(FoundationInternationalization PROPERTIES
> +        IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}FoundationInternationalization${CMAKE_@buildType@_LIBRARY_SUFFIX}"
> +        INTERFACE_INCLUDE_DIRECTORIES "@dev@/lib/swift/@swiftPlatform@"
> +)
> +
> +target_link_libraries(FoundationEssentials INTERFACE
> +        _FoundationICU

> How are these files produced? Are they supposed to match some upstream source files?

Upstream assumes that you are building everything next to each other. These were hand-written to provide enough glue to build the Swift toolchain because the upstream files are not really suitable for our purpose.

I can look at fixing this one when I have time later tonight or tomorrow, but it’s not really intended for packages outside the toolchain to use these. There’s no way to stop people from doing that short of removing the packages from the package set, which I’d rather not do if possible.
