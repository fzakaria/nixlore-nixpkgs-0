From: "non-bin" <non-bin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ghostty
Date: Wed, 03 Dec 2025 04:25:54 +0000
Message-ID: <467368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467368
X-GitHub-Login: non-bin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce
```shell
nix-shell -p ghostty
```
### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/job/nixos/release-25.05/nixpkgs.ghostty.x86_64-linux

### Relevant log output
```console
...
Making all in Framework
make[4]: Entering directory '/build/CUnit-2.1-3/CUnit/Sources/Framework'
/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash ../../../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../../..  -I../../../CUnit/Headers   -DRELEASE=@RELEASE@ -Wall -W -pedantic -Wshadow -ansi -I/build/CUnit-2.1-3/CUnit/Headers -std=c99 -c -o CUError.lo CUError.c
error: cannot download ghostty-themes.tgz from any mirror
building '/nix/store/rpldpnpbkxiav4ai0xarxxkhvvm3waj9-case-insensitive-1.2.1.0.tar.gz.drv'...
error: Cannot build '/nix/store/0q4x7yk0gg9xbw936dsssk1ygna401y7-ghostty-themes.tgz.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/scyi5wp68xqyl9gpc273wm2n5621wkzl-ghostty-themes.tgz
       Last 17 log lines:
       >
       > trying https://github.com/mbadolato/iTerm2-Color-Schemes/releases/download/release-20251002-142451-4a5043e/ghostty-themes.tgz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
       > curl: (22) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
       > Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
       >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
       > Warning: left.
       >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
       >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download ghostty-themes.tgz from any mirror
       For full logs, run:
         nix log /nix/store/0q4x7yk0gg9xbw936dsssk1ygna401y7-ghostty-themes.tgz.drv
error: Cannot build '/nix/store/06g929lnijpnag9nwlshvmgbgfzmlys3-iterm2_themes.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/z84qdni4kr84d0rczr5y4mvnbazf1ym4-iterm2_themes
building '/nix/store/i3173banyxnq4hnxbscpy2x7wcb1bzfj-cassava-0.5.4.1.tar.gz.drv'...
building '/nix/store/9iak68agjw5zw9br73gw6bqml4ac4c8b-catch2-3.11.0.drv'...
building '/nix/store/gxsgdlbdd7848vvsbandgbzydhq3wrgy-cborg-0.2.10.0-r3.cabal.drv'...
error: Cannot build '/nix/store/qizj5v0551ayb5hyrfxckzgc1sma31ra-ghostty-cache-1.2.3.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/x9bm1cliqkq0vv0njhrblakl8b8qfc27-ghostty-cache-1.2.3
error: Cannot build '/nix/store/nn856mjs7xzxls2k6x7r35yj3gccxc1k-ghostty-1.2.3.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/2v93fk42s07q2s4jmkkfh9a0a6hswmr9-ghostty-1.2.3-man
         /nix/store/4d5vswgrf8nh6vrj5jmj26zsh964g6k2-ghostty-1.2.3-terminfo
         /nix/store/dmlqg6vj6wpnhmc814f009qndpxq7hwz-ghostty-1.2.3
         /nix/store/hbysx5qkjanw1b1naqz7f9fxz3y1k1ih-ghostty-1.2.3-shell_integration
         /nix/store/jzivyc03566v0ly5bn6d4hd6rf3snix6-ghostty-1.2.3-vim
```
### Additional context

<https://github.com/mbadolato/iTerm2-Color-Schemes/releases/release-20251002-142451-4a5043e> doesn't have any assets, they may have been removed since Hydra last built it.

I'm not sure why, but it seems like my system isn't properly using the binary cache because everything is building locally

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.9, NixOS, 26.05 (Yarara), 26.05.20251130.2d293cb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/3w2nr2aq2gp76nb6lh1alx6h10mwvp5d-source`

### Notify maintainers

@jcollie @pluiedev @getchoo

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/467368
