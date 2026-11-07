From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups: 2.4.19 -> 2.4.20
Date: Sat, 07 Nov 2026 15:29:09 +0000
Message-ID: <583991.c6709012001@nixpkgs.nixlore.dev>
In-Reply-To: <583991@nixpkgs.nixlore.dev>
References: <583991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583991#issuecomment-6709012001
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Review per https://github.com/NixOS/nixpkgs/tree/1d060086d60cb76a40cf37109f979d88a5bd6396/pkgs#package-updates

Everything below built/tested on `x86_64-linux`, after cherry-picking [the commit](https://github.com/NixOS/nixpkgs/pull/583991/commits/6fc4936b770abc8f6ce364ebd9227465efec3ec1) onto [current/recent `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/1d060086d60cb76a40cf37109f979d88a5bd6396).

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] executables tested on ARCHITECTURE  (*too many*)
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build  (*too many*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [x] license still matches upstream
- [x] `pkgs.cups.tests` build/pass (this includes `nixosTests.printing-*`)
- [x] `pkgsCross.aarch64-multiplatform.cups` builds
- [ ] `pkgsCross.musl64.cups` cannot be build (dependency `tzdata` fails)
- [ ] `pkgsStatic.cups` cannot be built ([dependency `pam` does not support static linking](https://github.com/NixOS/nixpkgs/blob/1d060086d60cb76a40cf37109f979d88a5bd6396/pkgs/by-name/li/linux-pam/package.nix#L151))
- [x] `pkgsi686Linux.cups` builds
- [x] printing works: `cups` called printer filters and backends as expected. (I didn't print on real printer hardware, but verified that backends are invoked and data is delivered to them.)

##### Comments

Notifying [aspiring cups maintainer](https://github.com/NixOS/nixpkgs/pull/529745) @nick-linux8
