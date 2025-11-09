From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pv: 1.9.44 -> 1.10.0
Date: Sun, 09 Nov 2025 09:07:53 +0000
Message-ID: <459762.r3439580080@nixpkgs.nixlore.dev>
In-Reply-To: <459762@nixpkgs.nixlore.dev>
References: <459762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459762#pullrequestreview-3439580080
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/ae814fd3904b621d8ab97418f1d0f2eb0d3716f4/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [x] executables tested on `x86_64-linux`
- [x] any change of upstream are verified (*none*)
- [x] the motives for any special packaging choices are documented (*none*)
- [ ] all depending packages build (*already done by @r-ryantm, see above*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed (*none*)
- [x] patches that are remotely available are fetched rather than vendored (*none*)

More, built/tested after cherry-picking the commit onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/ae814fd3904b621d8ab97418f1d0f2eb0d3716f4):

- [x] license still matches upstream
- [x] `head -c 9999999999 /dev/urandom | pv > /dev/zero` works, looks nice as expected
- [x] `head -c 9999999999 /dev/urandom | pv -cN 1 | tr -d a-z | tr -d A-Z | pv -cN 2 > /dev/zero` works, looks nice as expected

##### Comments

I inspected the packages that @r-ryantm reported as build failures:

*   `heptabase` also fails on [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/ae814fd3904b621d8ab97418f1d0f2eb0d3716f4).
*   All those `*swh*` packages also fail on [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/ae814fd3904b621d8ab97418f1d0f2eb0d3716f4), due to failing `python3.1{2,3}-swh-core-4.5.2`.
*   `krunker` builds on [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/ae814fd3904b621d8ab97418f1d0f2eb0d3716f4), but it builds also after cherry-picking this pull request's commit, so that reported failure shouldn't be a problem.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
