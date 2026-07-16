From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: unify and fix packages using R CMD config --ldflags
Date: Thu, 16 Jul 2026 10:24:14 +0000
Message-ID: <542307.c4990771343@nixpkgs.nixlore.dev>
In-Reply-To: <542307@nixpkgs.nixlore.dev>
References: <542307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542307#issuecomment-4990771343
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are the flags that get printed by `--ldflags`:

`-L/nix/store/n2r7cb0l9w9wx02k2hpwgzzp5vmb216a-pcre2-10.46/lib -lpcre2-8 -ldeflate -lzstd -llzma -lbz2 -lz -lrt -ldl -lm -licuuc -licui18n`

Most of the logic for constructing this in the R source is inside `./configure.am` and `./m4/R.m4`

`pcre2` has both `-L` and `-l` entries because they are generated via `pkg-config libpcre2-8 --libs`

The other `-l` flags are just manually appended from `./m4/R.m4`.

We could probably solve the issue by adding `-L` entries for the other dependencies as well.

In any case, I added the comment above the deps so that we know that there is still work to be done.
