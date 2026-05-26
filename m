From: "link2xt" <link2xt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atf: fix cross build on Darwin
Date: Tue, 26 May 2026 00:52:44 +0000
Message-ID: <510292.c4538598740@nixpkgs.nixlore.dev>
In-Reply-To: <510292@nixpkgs.nixlore.dev>
References: <510292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510292#issuecomment-4538598740
X-GitHub-Login: link2xt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still fails when I run in `nixpkgs`: `nix-build -E '(import ./. ) { crossSystem.config = "aarch64-darwin"; }' -A atf`

I checked out commit 3ab9d060325cbb7d5d06029cf476d5d913ecbaa3, current `master` of nixpkgs.

Fails with this:
```
checking whether aarch64-darwin-clang++ -std=c++14 supports -Wpointer-arith... yes
checking whether aarch64-darwin-clang++ -std=c++14 supports -Wredundant-decls... yes
checking whether aarch64-darwin-clang++ -std=c++14 supports -Wreturn-type... yes
checking whether aarch64-darwin-clang++ -std=c++14 supports -Wshadow... yes
checking whether aarch64-darwin-clang++ -std=c++14 supports -Wsign-compare... yes
checking whether aarch64-darwin-clang++ -std=c++14 supports -Wswitch... yes
checking whether aarch64-darwin-clang++ -std=c++14 supports -Wwrite-strings... yes
checking whether aarch64-darwin-clang++ -std=c++14 supports -DNDEBUG... yes
checking whether aarch64-darwin-clang++ -std=c++14 supports -Wabi... yes
checking whether aarch64-darwin-clang++ -std=c++14 supports -Wctor-dtor-privacy... yes
checking whether aarch64-darwin-clang++ -std=c++14 supports -Wno-deprecated... yes
checking whether aarch64-darwin-clang++ -std=c++14 supports -Wno-non-template-friend... no
checking whether aarch64-darwin-clang++ -std=c++14 supports -Wno-pmf-conversions... no
checking whether aarch64-darwin-clang++ -std=c++14 supports -Wnon-virtual-dtor... yes
checking whether aarch64-darwin-clang++ -std=c++14 supports -Woverloaded-virtual... yes
checking whether aarch64-darwin-clang++ -std=c++14 supports -Wreorder... yes
checking whether aarch64-darwin-clang++ -std=c++14 supports -Wsign-promo... yes
checking whether aarch64-darwin-clang++ -std=c++14 supports -Wsynth... yes
checking whether vsnprintf is in std... no
checking whether getopt allows a + sign for POSIX behavior... configure: error: in '/private/tmp/nix-build-atf-aarch64-darwin-0.23.drv-0/source':
configure: error: cannot run test program while cross compiling
See 'config.log' for more details
error: builder for '/nix/store/xhxkcy0gnyr6p56byci10mrxsrn1cxl9-atf-aarch64-darwin-0.23.drv' failed with exit code 1;
       last 25 log lines:
       > checking whether aarch64-darwin-clang++ -std=c++14 supports -Wall... yes
       > checking whether aarch64-darwin-clang++ -std=c++14 supports -Wcast-qual... yes
       > checking whether aarch64-darwin-clang++ -std=c++14 supports -Wextra... yes
       > checking whether aarch64-darwin-clang++ -std=c++14 supports -Wpointer-arith... yes
       > checking whether aarch64-darwin-clang++ -std=c++14 supports -Wredundant-decls... yes
       > checking whether aarch64-darwin-clang++ -std=c++14 supports -Wreturn-type... yes
       > checking whether aarch64-darwin-clang++ -std=c++14 supports -Wshadow... yes
       > checking whether aarch64-darwin-clang++ -std=c++14 supports -Wsign-compare... yes
       > checking whether aarch64-darwin-clang++ -std=c++14 supports -Wswitch... yes
       > checking whether aarch64-darwin-clang++ -std=c++14 supports -Wwrite-strings... yes
       > checking whether aarch64-darwin-clang++ -std=c++14 supports -DNDEBUG... yes
       > checking whether aarch64-darwin-clang++ -std=c++14 supports -Wabi... yes
       > checking whether aarch64-darwin-clang++ -std=c++14 supports -Wctor-dtor-privacy... yes
       > checking whether aarch64-darwin-clang++ -std=c++14 supports -Wno-deprecated... yes
       > checking whether aarch64-darwin-clang++ -std=c++14 supports -Wno-non-template-friend... no
       > checking whether aarch64-darwin-clang++ -std=c++14 supports -Wno-pmf-conversions... no
       > checking whether aarch64-darwin-clang++ -std=c++14 supports -Wnon-virtual-dtor... yes
       > checking whether aarch64-darwin-clang++ -std=c++14 supports -Woverloaded-virtual... yes
       > checking whether aarch64-darwin-clang++ -std=c++14 supports -Wreorder... yes
       > checking whether aarch64-darwin-clang++ -std=c++14 supports -Wsign-promo... yes
       > checking whether aarch64-darwin-clang++ -std=c++14 supports -Wsynth... yes
       > checking whether vsnprintf is in std... no
       > checking whether getopt allows a + sign for POSIX behavior... configure: error: in '/private/tmp/nix-build-atf-aarch64-darwin-0.23.drv-0/source':
       > configure: error: cannot run test program while cross compiling
       > See 'config.log' for more details
       For full logs, run 'nix log /nix/store/xhxkcy0gnyr6p56byci10mrxsrn1cxl9-atf-aarch64-darwin-0.23.drv'.
```
