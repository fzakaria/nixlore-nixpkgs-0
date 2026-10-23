From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: remove obsolete x86_64-darwin code
Date: Fri, 23 Oct 2026 18:17:38 +0000
Message-ID: <572291.rc4362860603@nixpkgs.nixlore.dev>
In-Reply-To: <572291.patch.dabcce9f7228@nixpkgs.nixlore.dev>
References: <572291@nixpkgs.nixlore.dev> <572291.patch.dabcce9f7228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572291#discussion_r4362860603
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fm/fmi-reference-fmus/package.nix b/pkgs/by-name/fm/fmi-reference-fmus/package.nix
> @@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
>      # CMakeLists.txt explicitly states support for aarch64-darwin, but
>      # the build fails in a Nix environment. C.f.
>      # <https://github.com/NixOS/nixpkgs/pull/397658#issuecomment-2851958172>.
> -    broken = with stdenv.hostPlatform; isAarch64 && isDarwin;
> +    broken = stdenv.hostPlatform.isDarwin;

fmi-reference-fmus builds if I add `(lib.cmakeFeatures "FMI_ARCHITECTURE"  stdenv.hostPlatform.parsed.cpu.name)` to `cmakeFlags`.

The `CMakeList.txt` assumes that `CMAKE_HOST_SYSTEM_PROCESSOR` will always be aarch64 on 64-bit ARM, but it’s the result of `uname -m`, which is `arm64` on Darwin.

https://cmake.org/cmake/help/latest/variable/CMAKE_HOST_SYSTEM_PROCESSOR.html
