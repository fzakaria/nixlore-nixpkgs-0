From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute2: 6.18.0 -> 6.19.0
Date: Mon, 23 Feb 2026 17:38:10 +0000
Message-ID: <492683.r3842564754@nixpkgs.nixlore.dev>
In-Reply-To: <492683@nixpkgs.nixlore.dev>
References: <492683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492683#pullrequestreview-3842564754
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Review per https://github.com/NixOS/nixpkgs/tree/0182a361324364ae3f436a63005877674cf45efb/pkgs#package-updates

##### Reviewed points

Everything below built/tested on `x86_64-linux`, after cherry-picking the commit onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/0182a361324364ae3f436a63005877674cf45efb).

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] executables tested on `x86_64-linux`
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [x] license still matches upstream
- [ ] `iproute2.tests` (= `pkgsStatic.iproute2`) **fails**
- [ ] `pkgsMusl.iproute2` **fails**
- [x] `pkgs.iproute2`: `ip addr`, `ip link`, `ip route` work as expected

##### Comments

For the record: [This is the announcement](https://lore.kernel.org/netdev/20260221081009.45f00ca8@phoenix.local)

There is one commit `fix 'UINT_MAX' undeclared with build with musl libc` listed there. I can't judge whether it is related to the failure of `pkgsStatic.iproute2`.
