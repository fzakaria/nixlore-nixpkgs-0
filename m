From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add clang64 toolchain to pkgsCross
Date: Wed, 07 Jan 2026 15:54:11 +0000
Message-ID: <450796.rc2669019472@nixpkgs.nixlore.dev>
In-Reply-To: <450796.rc2668338971@nixpkgs.nixlore.dev>
References: <450796@nixpkgs.nixlore.dev> <450796.rc2668338971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450796#discussion_r2669019472
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-cross.nix b/pkgs/top-level/release-cross.nix
> @@ -204,11 +204,12 @@ in
> [...]
> -  # Test some cross builds on 64 bit mingw-w64
> -  crossMingwW64 = mapTestOnCross systems.examples.mingwW64 windowsCommon;
> +  # Test some cross builds on various mingw-w64 platforms
> +  crossMingw32 = mapTestOnCross systems.examples.mingw-msvcrt-i686 windowsCommon;
> +  cross-mingw-msvcrt-x86_64 = mapTestOnCross systems.examples.mingw-msvcrt-x86_64 windowsCommon;
> +  cross-mingw-ucrt-x86_64 = mapTestOnCross systems.examples.mingw-ucrt-x86_64 windowsCommon;
> +  cross-mingw-ucrt-x86_64-llvm = mapTestOnCross systems.examples.mingw-ucrt-x86_64-llvm windowsCommon;
> +  cross-mingw-ucrt-aarch64 = mapTestOnCross systems.examples.mingw-ucrt-aarch64 windowsCommon;

Yes it would have helped us on the journey of creating this pr and catching issues earlier eg. [this pr](https://github.com/msys2/MINGW-packages/pull/22499). This is also will be required for building bash needed for the stdenv for windows migrating it to powershell = hundreds of thousands of packages not working.
