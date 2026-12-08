From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: remove unused/explicit nettle dependency
Date: Tue, 08 Dec 2026 13:49:27 +0000
Message-ID: <599239.rc4841738306@nixpkgs.nixlore.dev>
In-Reply-To: <599239.patch.afa8d97dd573@nixpkgs.nixlore.dev>
References: <599239@nixpkgs.nixlore.dev> <599239.patch.afa8d97dd573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599239#discussion_r4841738306
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mir/common.nix b/pkgs/servers/mir/common.nix
> @@ -165,7 +164,6 @@ stdenv.mkDerivation (
>        yaml-cpp
>        lttng-ust
>        libgbm
> -      nettle

Breaks `mir_2_15` and thus the Lomiri DE.
```
mir> -- Checking for module 'nettle'
mir> --   No package 'nettle' found
mir> CMake Error at /nix/store/alba1v6yhnp6j9r61vi1cvvqd613l5xk-cmake-4.5.0/share/cmake-4.5/Modules/FindPkgConfig.cmake:1243 (message):
mir>   The following required packages were not found:
mir> 
mir>    - nettle
mir> 
mir> Call Stack (most recent call first):
mir>   /nix/store/alba1v6yhnp6j9r61vi1cvvqd613l5xk-cmake-4.5.0/share/cmake-4.5/Modules/FindPkgConfig.cmake:1295 (_pkg_check_modules_internal)
mir>   src/cookie/CMakeLists.txt:1 (pkg_check_modules)
mir> 
mir> 
mir> -- Configuring incomplete, errors occurred!
```
Please make it optional based on `version < 2.17.0`, which is when the mircookie component was dropped.

https://github.com/NixOS/nixpkgs/blob/c555305170f8bdcc9d420912c04cdf3d6d61d08c/pkgs/servers/mir/common.nix#L337
