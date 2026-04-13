From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parted: 3.6 -> 3.7
Date: Mon, 13 Apr 2026 17:27:36 +0000
Message-ID: <509452.r4100683819@nixpkgs.nixlore.dev>
In-Reply-To: <509452@nixpkgs.nixlore.dev>
References: <509452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509452#pullrequestreview-4100683819
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for assuming maintainership of this package, @kybe236 !

#### Review per https://github.com/NixOS/nixpkgs/tree/4c1018dae018162ec878d42fec712642d214fdfa/pkgs#package-updates

Everything below built/tested on `x86_64-linux`, after rebasing the branch onto [current nixos-unstable](https://github.com/NixOS/nixpkgs/tree/4c1018dae018162ec878d42fec712642d214fdfa).

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] executables tested on `x86_64-linux`
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*not severe, but see below*)
- [ ] all depending packages build  (*too many*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [x] license still matches upstream
- [ ] command line tools  (*not tested*)
- [x] created/modified lots of partitions with `pyparted` (this isn't `parted`, but `parted` is a dependency of `pyparted`, so that suggests that the `parted` functionality still works)
- [x] `nixosTests.installer.{swraid,lvm,simpleUefiSystemdBoot}` build/pass (they use `parted` to create/modify partitions)

##### Possible improvements

Why is `pkg-config` added? I suggest to document that in the commit message (but for me, can also be merged without this).

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
