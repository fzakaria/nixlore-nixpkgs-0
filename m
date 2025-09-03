From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cling: 1.0 -> 1.2
Date: Wed, 03 Sep 2025 05:59:24 +0000
Message-ID: <439741.c3247790263@nixpkgs.nixlore.dev>
In-Reply-To: <439741@nixpkgs.nixlore.dev>
References: <439741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439741#issuecomment-3247790263
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I hope that some of the stuff in https://github.com/NixOS/nixpkgs/pull/439740 can be of use in future to potentially simplify the derivation here and make it more robust to changes in our wrappers (e.g. we’re moving to using the system libc++ on Darwin, which might require adjustments here).

Huh. I think that if `clangStdenv` remains a reasonable clang/llvm toolchain, the current version will still work?

I wasn't familiar with `mkLLVMPackages` before, that looks interesting. This package is a tricky one to iterate on though, as constantly rebuilding Clang can take a long time.

I'm not sure I understand what this part is doing, it looks like it's trying to pretend Cling is a compiler?

https://github.com/emilazy/nixpkgs/blob/9b370d7a3d2bdf28067bc258b50260052e242573/pkgs/by-name/cl/cling/package.nix#L87-L89
