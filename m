From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add clang64 toolchain to pkgsCross
Date: Thu, 08 Jan 2026 19:13:01 +0000
Message-ID: <450796.rc2673555264@nixpkgs.nixlore.dev>
In-Reply-To: <450796.rc2668338971@nixpkgs.nixlore.dev>
References: <450796@nixpkgs.nixlore.dev> <450796.rc2668338971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450796#discussion_r2673555264
X-GitHub-Login: Ericson2314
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

These are currently very small jobsets, so I am hoping that it should be fine.

If we ever cross-compile more stuff at scale, I might only do (UCRT-LLVM) * (x86_64, Aarch64). How does that sound?

(I am hoping we'll eventually do more native compilation at scale, and we fund-raise around this, and have more or fewer package sets accordingly.)
