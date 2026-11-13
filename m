From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshfs: 3.7.6 -> 3.7.7
Date: Fri, 13 Nov 2026 14:50:33 +0000
Message-ID: <586670.r5893100062@nixpkgs.nixlore.dev>
In-Reply-To: <586670@nixpkgs.nixlore.dev>
References: <586670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586670#pullrequestreview-5893100062
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/d4f25a3e562008648d45bcf2d70bcc7422cad84e/pkgs#package-updates

Everything below built/tested on `x86_64-linux`, after rebasing [the commit](https://github.com/NixOS/nixpkgs/pull/586670/commits/c64cba4c011f52265058d651301322d6c0a1e8e3) onto [current/recent `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/d4f25a3e562008648d45bcf2d70bcc7422cad84e).

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [x] executables tested on `x86_64-linux` (*only `sshfs`, not its symlinks*)
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build  (*already done by @r-ryantm and @yzhou216, see above*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [x] license matches upstream  (*that's how I read [COPYING](https://github.com/libfuse/sshfs/blob/ab648e583fe6490f910ec37414408a01fc772227/COPYING)*)
- [x] `pkgs{,Cross.aarch64-multiplatform,Static,i686Linux}.sshfs-fuse` build
- [ ] `pkgsCross.musl64.sshfs-fuse` cannot be built, as a dependency (`tzdata`) fails
- [x] `pkgs.nixosTests.locate` builds/passes (uses `sshfs`)
- [ ] `pkgs.sshfs.tests` does not exist
- [x] `${pkgs.sshfs}/bin/sshfs machine:remote-dir local-mountpoint` mounts the remote directory and permits reading and writing files
- [ ] `${pkgsStatic.sshfs}/bin/sshfs machine:remote-dir local-mountpoint` *fails to connect with `read: Connection reset by peer`*. However, I also observe that with [current/recent `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/d4f25a3e562008648d45bcf2d70bcc7422cad84e), so it's not a regression caused by this update.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
