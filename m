From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parted: 3.7 -> 3.8
Date: Fri, 25 Sep 2026 17:24:29 +0000
Message-ID: <566522.r5320607961@nixpkgs.nixlore.dev>
In-Reply-To: <566522@nixpkgs.nixlore.dev>
References: <566522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566522#pullrequestreview-5320607961
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/4975466d324710c576dc11ad614684e6bd8cad8e/pkgs#package-updates

Everything below built/tested on `x86_64-linux`, after cherry-picking [the commit](https://github.com/NixOS/nixpkgs/pull/566522/commits/33a7a2af8ce7ea80eaf8c925c88cfabad035372f) onto [current/recent `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/4975466d324710c576dc11ad614684e6bd8cad8e).

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] executables tested on `x86_64-linux` (*only `parted`, see below*)
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build  (*already done by @r-ryantm, see above*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [x] license still matches upstream
- [ ] command line tools  (*not tested directly*)
- [x] created/modified lots of partitions with `pyparted` (this isn't `parted`, but `parted` is a dependency of `pyparted`, so that suggests that the `parted` functionality still works)
- [x] `nixosTests.{bcache{,fs},os-prober,tzpfms,virtualbox.headless,zfs.expand-partitions}` build/pass (they use `parted mklabel` and `parted mkpart` to setup their test environment)
- [x] `pkgs{,i686Linux,Static,Cross.aarch64-multiplatform}.parted` build
- [ ] `pkgs.parted.passthru.tests`  *does not exist*

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
