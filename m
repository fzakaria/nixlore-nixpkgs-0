From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright-driver: fix webkit build
Date: Sat, 19 Jul 2025 08:27:58 +0000
Message-ID: <425767.c3092161315@nixpkgs.nixlore.dev>
In-Reply-To: <425767@nixpkgs.nixlore.dev>
References: <425767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425767#issuecomment-3092161315
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> heya!
> 
> the build is nearly working for me, but `auto-patchelf` is not:
> 
> ```
>     libtasn1.so.6 -> found: /nix/store/2q56iahyx3ylqxnaajz44gl6ahp03n40-libtasn1-4.20.0/lib
>     libgbm.so.1 -> found: /nix/store/zhw81jsm03gwgj7mcqcr655m25qsn6gk-mesa-libgbm-25.1.0/lib
>     libdrm.so.2 -> found: /nix/store/p2ras15qclfyq0bqwiq9kg2h90kcx29h-libdrm-2.4.124/lib
>     libstdc++.so.6 -> found: /nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib
>     libgcc_s.so.1 -> found: /nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib
> setting RPATH to: /nix/store/dv9s0nwqlkfs3y6d2y609g4yb7q4vw29-playwright-webkit/minibrowser-wpe/lib:/nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib:/nix/store/2s3hvaaw>
> searching for dependencies of /nix/store/dv9s0nwqlkfs3y6d2y609g4yb7q4vw29-playwright-webkit/minibrowser-wpe/lib/libwpe-1.0.so.1.9.3
>     libxkbcommon.so.0 -> found: /nix/store/dxh4x7x96lfadv500bdw3m2b3h4a3vwa-libxkbcommon-1.10.0/lib
>     libstdc++.so.6 -> found: /nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib
>     libgcc_s.so.1 -> found: /nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib
> setting RPATH to: /nix/store/dxh4x7x96lfadv500bdw3m2b3h4a3vwa-libxkbcommon-1.10.0/lib:/nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib:/nix/store/h8x8m2vcaqd13sm794q>
> auto-patchelf: 2 dependencies could not be satisfied
> error: auto-patchelf could not satisfy dependency libxml2.so.2 wanted by /nix/store/dv9s0nwqlkfs3y6d2y609g4yb7q4vw29-playwright-webkit/minibrowser-wpe/bin/.MiniBrowser-wrapped
> error: auto-patchelf could not satisfy dependency libxml2.so.2 wanted by /nix/store/dv9s0nwqlkfs3y6d2y609g4yb7q4vw29-playwright-webkit/minibrowser-wpe/lib/libWPEWebKit-2.0.so.1.6.0
> auto-patchelf failed to find all the required dependencies.
> Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
> ```

I believe this problem was fixed in master https://github.com/NixOS/nixpkgs/pull/418639
