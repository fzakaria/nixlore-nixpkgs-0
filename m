From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pv: 1.11.0 -> 1.12.0
Date: Sat, 19 Sep 2026 06:52:20 +0000
Message-ID: <564784.r5254921911@nixpkgs.nixlore.dev>
In-Reply-To: <564784@nixpkgs.nixlore.dev>
References: <564784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564784#pullrequestreview-5254921911
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/e554fab72f81915600f3f449b786fd9af40439a5/pkgs#package-updates

Everything below built/tested on `x86_64-linux` inside a current NixOS 26.05, after cherry-picking [the commit](https://github.com/NixOS/nixpkgs/pull/564784/commits/c99fd616d2fd384690df238d8025b42fead49c09) onto [current nixos-unstable](https://github.com/NixOS/nixpkgs/tree/e554fab72f81915600f3f449b786fd9af40439a5).

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [x] executables tested on `x86_64-linux`
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build  (*already done by @r-ryantm, see above*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More, built/tested after cherry-picking the commit onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/ae814fd3904b621d8ab97418f1d0f2eb0d3716f4):

- [x] license still matches upstream
- [ ] `pkgs.pv.tests` build/pass  (*already verified by @r-ryantm, see above*)
- [x] `pkgs{,Static,Cross.aarch64-multiplatform}.pv` build
- [x] `head -c 9999999999 /dev/urandom | pv > /dev/zero` works, looks nice as expected
- [x] `head -c 9999999999 /dev/urandom | pv -cN 1 | tr -d a-z | tr -d A-Z | pv -cN 2 > /dev/zero` works, looks nice as expected

##### Comments

I tried rebuilding the four packages that @r-ryantm reported as build failures. They fail due to download problems, so that shouldn't be related to the update at hand.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
