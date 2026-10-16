From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: 3.5.0 -> 3.5.1
Date: Fri, 16 Oct 2026 15:11:59 +0000
Message-ID: <570192.r5549739055@nixpkgs.nixlore.dev>
In-Reply-To: <570192@nixpkgs.nixlore.dev>
References: <570192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570192#pullrequestreview-5549739055
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Review per https://github.com/NixOS/nixpkgs/tree/55bfb4d7437bd4e09ab7cba58a43bd68eb310044/pkgs#package-updates

Everything below built/tested on `x86_64-linux`, after cherry-picking [the commit](https://github.com/NixOS/nixpkgs/pull/570192/commits/d3f2992f23424b43e34aafa739ebd2e5026fcab6) onto [current/recent `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/55bfb4d7437bd4e09ab7cba58a43bd68eb310044).

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on *`x86_64-linux`*
- [ ] executables tested on ARCHITECTURE  (*only `rsync`*)
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build  (*too many*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [x] license matches upstream
- [x] `pkgs{,i686Linux,Cross.aarch64-multiplatform}.rsync` build (note: `pkgs.i686Linux.rsync` fails on [current/recent `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/55bfb4d7437bd4e09ab7cba58a43bd68eb310044))
- [ ] `pkgsStatic.rsync` **fails to build**; it does not fail on [current/recent `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/55bfb4d7437bd4e09ab7cba58a43bd68eb310044)
- [ ] `pkgsCross.musl64.rsync` **fails to build**, but that one also fails on [current/recent `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/55bfb4d7437bd4e09ab7cba58a43bd68eb310044)
- [x] `rsync.tests` build/pass
- [x] `rsync -r server:/some/path/ /local/path` copies files (remote uses older rsync)
- [x] `rsync -r /local/path/ server:/some/path` copies files (remote uses older rsync)

##### Possible improvements & Comments

I don't know anything about `libidn2`, so I can't judge about the changes related to it.  However, when building `pkgsStatic.rsync`, the error message

> `Failed to find idn2_lookup_ul function in idn2 lib`

suggests it contributes somehow to the new build error.  Unfortunatelly I know very few about cross compiling.  Maybe it would be a good idea to change the default value of `enableIDN` depending on the runtime architecture? `pkgsStatic.rsync` builds fine With `enableIDN=false`.

Otherwise this looks fine. I don't know if `pkgsStatic.rsync` should block the merge.
