From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socat: 1.8.0.3 -> 1.8.1.0
Date: Thu, 18 Dec 2025 17:13:44 +0000
Message-ID: <469283.r3594036642@nixpkgs.nixlore.dev>
In-Reply-To: <469283@nixpkgs.nixlore.dev>
References: <469283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469283#pullrequestreview-3594036642
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/1306659b587dc277866c7b69eb97e5f07864d8c4/pkgs#package-updates

##### Reviewed points

Everything below tested on `x86_64-linux`, after cherry-picking the commit onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/1306659b587dc277866c7b69eb97e5f07864d8c4):

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] executables tested on ARCHITECTURE
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [x] license still matches upstream
- [ ] `socat.tests` build/pass (**see below**)
- [x] `socat tcp-listen:12345 -` works fine
- [x] `socat pty,link=/dev/modem,ignoreeof /dev/null,ignoreeof` works fine (used by one of my vm tests to simulate a broken serial modem)

##### Comments

Note: As @r-ryantm already observed, `socat.tests = pkgsMusl.socat` **fails**.  That failure is caused by the update, i.e., `pkgsMusl.socat` builds fine on [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/1306659b587dc277866c7b69eb97e5f07864d8c4).

Notifying @alyssais , as you added that test to the package.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
