From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: arrow 19 compilation fix with protobuf 30; snappy: restore of RTTI patch
Date: Sun, 27 Jul 2025 16:46:29 +0000
Message-ID: <427905.c3124533735@nixpkgs.nixlore.dev>
In-Reply-To: <427905@nixpkgs.nixlore.dev>
References: <427905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427905#issuecomment-3124533735
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But to address longer term maintainability health it would be nice if `ceph` would not require patched source of `snappy`.

As far *as I understand* (which may well be wrong), any application using *dlopen* but still requiring to extend a certain class does require that patch, and upstream has rejected that patch on grounds that they want to use the same compilation environment as Google Chrome regardless of breaking other software.
My impression is that Ceph's usage is legitimate and absolutely within what software normally does (given that Ceph uses a lot of Python the *dlopen* part does make sense).

grumble
I do not see a future where the patch is not needed, and also given that [Google is a very small startup](https://www.nasdaq.com/market-activity/stocks/goog) with limited resources and [barely any involvement with build systems or CI](https://en.wikipedia.org/wiki/Bazel_(software)) I fully understand why they simply cannot afford the maintenance burden of a change which removes code actively messing with provided compile options.
If upstream [provided those options at compile time externally](https://github.com/NixOS/nixpkgs/blob/63ba1c64e697b6dc48754ea62aeaa8c33d04c0f5/pkgs/by-name/c2/c2ffi/package.nix#L52) (i.e. within their own build) instead of literally search and replacing them within cmake, none of this would be required in the first place but – again – such [a small company sometimes has to cut corners](https://www.trueup.io/co/google#layoffs) lest they [lose out to bigger competitors](https://searchengineland.com/google-search-market-share-drops-2024-450497) on the market.
