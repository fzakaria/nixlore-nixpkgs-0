From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oath-toolkit: 2.6.12 -> 2.6.13
Date: Sun, 03 Aug 2025 14:02:45 +0000
Message-ID: <430405.r3082190679@nixpkgs.nixlore.dev>
In-Reply-To: <430405@nixpkgs.nixlore.dev>
References: <430405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430405#pullrequestreview-3082190679
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/94def634a20494ee057c76998843c015909d6311/pkgs#package-updates

##### Reviewed points

Tested after cherry-picking onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/94def634a20494ee057c76998843c015909d6311):

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [x] executables tested on `x86_64-linux`
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build  (already done by @r-ryantm )
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [x] `nixosTests.pam-oath-login` still builds/passes
- [x] `oathtool` command-line tool generates correct codes (I just used it to log in to GitHub)

##### Comments

-   Failing packages already fail on `master`:

    - [`ceph`](https://hydra.nixos.org/build/303344364)
    - [`ceph-csi`](https://hydra.nixos.org/build/303344399)
    - [`ceph-client`](https://hydra.nixos.org/build/303344370)
    - [`qemu_full`](https://hydra.nixos.org/build/303454159)
    - [`samba4Full`](https://hydra.nixos.org/build/304116589)

    all due to failing dependency `arrow-cpp`.

-   The package has no license.  I guess it would be gpl3+.  But that should not block this pull request.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
