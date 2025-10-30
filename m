From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: Add splicing utilities
Date: Thu, 30 Oct 2025 21:20:31 +0000
Message-ID: <426889.c3470297265@nixpkgs.nixlore.dev>
In-Reply-To: <426889@nixpkgs.nixlore.dev>
References: <426889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426889#issuecomment-3470297265
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy Good news

Numbers
With `nix shell nixpkgs#bench`
```bash
bench -- 'nix-instantiate --argstr crossSystem aarch64-linux --argstr system x86_64-linux -A nix -A nixfmt -A python3Packages.transformers -A pandoc'
```
Before:
```
benchmarking nix-instantiate --argstr crossSystem aarch64-linux --argstr system x86_64-linux -A nix -A nixfmt -A python3Packages.transformers -A pandoc
time                 1.931 s    (1.903 s .. 1.948 s)
                     1.000 R²   (1.000 R² .. 1.000 R²)
mean                 1.923 s    (1.908 s .. 1.929 s)
std dev              10.31 ms   (1.880 ms .. 13.41 ms)
variance introduced by outliers: 19% (moderately inflated)
```
After:
```
benchmarking nix-instantiate --argstr crossSystem aarch64-linux --argstr system x86_64-linux -A nix -A nixfmt -A python3Packages.transformers -A pandoc
time                 1.897 s    (1.869 s .. 1.948 s)
                     1.000 R²   (1.000 R² .. 1.000 R²)
mean                 1.939 s    (1.918 s .. 1.957 s)
std dev              21.37 ms   (12.47 ms .. 26.31 ms)
variance introduced by outliers: 19% (moderately inflated)
```
So those are too noisy, as usual.

`NIX_SHOW_STATS` relevant fields:
```
gc.totalBytes: 709977680 -> 710303424 (+0.045%)
values.number:  8841021 -> 8838549 (-)
envs.bytes: 70168192 -> 70466376 (+)
```
So that's a movement from value allocations to closure allocations, but the total allocations are up _insignificantly_.

The insignificant overhead (on the order of 0.05%) could easily be counteracted by future cleanups that remove the conversions and make things work with the single representation throughout.
