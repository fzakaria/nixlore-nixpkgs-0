From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup: 2.8.6 -> 2.8.7
Date: Sun, 02 Aug 2026 16:30:48 +0000
Message-ID: <544400.r4839173023@nixpkgs.nixlore.dev>
In-Reply-To: <544400@nixpkgs.nixlore.dev>
References: <544400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544400#pullrequestreview-4839173023
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/148bab9c1c3c53136ecb44a6ea356a0ed5b39b06/pkgs#package-updates

Everything below built/tested on `x86_64-linux` inside a current NixOS 26.05, after cherry-picking [the commit](https://github.com/NixOS/nixpkgs/pull/544400/commits/f424a73f4b9e26fe0f88e7922e6d6d04b1d663fc) onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/148bab9c1c3c53136ecb44a6ea356a0ed5b39b06).

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] executables tested on ARCHITECTURE
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build  (*too many*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [x] license still matches upstream
- [x] `nixosTests.luks` builds/passes
- [x] `cryptsetup.tests` all build/pass on my machine, in contrast to @r-ryantm's [report](https://github.com/NixOS/nixpkgs/pull/544400#issue-4944465559)
- [x] sub-commands `luksFormat`, `luksDump`, `luksOpen`, `luksOpen`, `luksAddKey`, `luksKillSlot` are all working as expected (tested with luks2 volumes)

##### Comments

Note that according to [ChangeLog](https://gitlab.com/cryptsetup/cryptsetup/-/raw/v2.8.7/docs/v2.8.7-ReleaseNotes), there are or will be some restrictions on usable algorithms or encryption modes on newer kernels.  I haven't noticed anything during testing, but we should be aware of possible upcoming changes.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
