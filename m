From: "gregorburger" <gregorburger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libwebp: fix mingw build
Date: Thu, 09 Apr 2026 13:34:46 +0000
Message-ID: <500981.c4214655264@nixpkgs.nixlore.dev>
In-Reply-To: <500981@nixpkgs.nixlore.dev>
References: <500981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500981#issuecomment-4214655264
X-GitHub-Login: gregorburger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Eveeifyeve I was not able to crosscompile with nixpkgs-review, I tried the following:
`$ nixpkgs-review -- pr --package pkgsCross.mingw-msvcrt-x86_64.libjpeg 500981`
and with the latest nixpkgs-review 
`$ nix run github:Mic92/nixpkgs-review#nixpkgs-review -- pr --pkgs=pkgsCross.mingw-msvcrt-x86_64 --post-result 500981`
they both seem to fail without reaching the build of the packages

I updated to master and successfully ran the following builds manually again:
`$ nix-build -A pkgsCross.mingw-msvcrt-x86_64.libwebp`
`$ nix-build -A pkgsCross.mingw-msvcrt-i686.libwebp`
`$ nix-build -A pkgsCross.mingw-msvcrt-i686.libwebp`
`$ nix-build -A pkgsCross.mingw-ucrt-x86_64.libwebp`

these two both fail at compile-rt package with pthread.h file not found:
`$ nix-build -A pkgsCross.mingw-ucrt-aarch64.libwebp`
`$ nix-build -A pkgsCross.mingw-ucrt-x86_64-llvm.libwebp`
