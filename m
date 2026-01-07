From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add clang64 toolchain to pkgsCross
Date: Wed, 07 Jan 2026 12:55:47 +0000
Message-ID: <450796.rc2668338971@nixpkgs.nixlore.dev>
In-Reply-To: <450796.patch.7d034687f2e7@nixpkgs.nixlore.dev>
References: <450796@nixpkgs.nixlore.dev> <450796.patch.7d034687f2e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450796#discussion_r2668338971
X-GitHub-Login: alyssais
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

Do we really need all of these on Hydra?
