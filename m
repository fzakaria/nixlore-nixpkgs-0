From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart_1_0: fix build, drop unused dependencies
Date: Mon, 09 Nov 2026 21:10:48 +0000
Message-ID: <584516.rc4518018933@nixpkgs.nixlore.dev>
In-Reply-To: <584516.patch.fd89e9b29634@nixpkgs.nixlore.dev>
References: <584516@nixpkgs.nixlore.dev> <584516.patch.fd89e9b29634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584516#discussion_r4518018933
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart_1_0/package.nix b/pkgs/by-name/st/stalwart_1_0/package.nix
> @@ -49,23 +44,24 @@ rustPlatform.buildRustPackage (finalAttrs: {
>        (stdenv.hostPlatform.isLinux && (stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isArmv7))
>        {
>          # Required to fix Stalwart on ARM systems with 16 KB page size.
> -        # Using rust-jemalloc-sys causes segmentation faults on x86_64.
>          JEMALLOC_SYS_WITH_LG_PAGE = 16;
>        };
>  
> +  # for jieba-rs's include-flate proc macro

I don't quite understand this comment.

I ended up needing these changes for `stalwart_1_0` update, and did not come across such error related to jieba-rs during build. I built locally on all platforms (aarch64, x86_64, darwin) without the `depsBuildBuild` defined.
