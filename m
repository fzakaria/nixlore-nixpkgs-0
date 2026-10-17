From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] swift: 6.3.3 -> 6.4.0
Date: Sat, 17 Oct 2026 19:49:41 +0000
Message-ID: <574002.rc4304229992@nixpkgs.nixlore.dev>
In-Reply-To: <574002.patch.25eac10fad09@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev> <574002.patch.25eac10fad09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002#discussion_r4304229992
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpm/files/SwiftPMConfig.cmake b/pkgs/development/compilers/swift/by-name/sw/swiftpm/files/SwiftPMConfig.cmake
> @@ -0,0 +1,83 @@
> [...]
> +        PackageDescription
> +)
> +
> +foreach (SwiftPMModule ${SwiftPMManifestModules})
> +    if (NOT TARGET ${SwiftPMModule})
> +        add_library(${SwiftPMModule} @buildType@ IMPORTED)
> +        set_target_properties(${SwiftPMModule} PROPERTIES
> +                IMPORTED_LOCATION "@lib@/lib/swift/@swiftPlatform@/pm/ManifestAPI/${CMAKE_@buildType@_LIBRARY_PREFIX}${SwiftPMModule}${CMAKE_@buildType@_LIBRARY_SUFFIX}"

I don't have artifacts just yet to confirm, but my clanker complains that the installed path doesn't have `@swiftPlatform@` component.
