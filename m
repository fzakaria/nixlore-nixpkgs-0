From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openapv: cache.nixos.org has hash mismatch for aarch64-linux
Date: Thu, 18 Jun 2026 19:35:26 +0000
Message-ID: <533028.c4745499383@nixpkgs.nixlore.dev>
In-Reply-To: <533028@nixpkgs.nixlore.dev>
References: <533028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533028#issuecomment-4745499383
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it's weird: The hashes in [the `.narinfo` file on the cache server](https://cache.nixos.org/0mg3mag909yg8pk14cjsppxs2px7iqfv.narinfo) don't match the actual archive ([download](https://cache.nixos.org/nar/1q42a29bjw701v658l1wppj4k8hgvv76b4xxj10dk7c2rzjxp4kw.nar.zst)):
```console
$ # Compressed hash (should match `FileHash`):
$ nix-hash --type sha256 --flat --base32 ~/Downloads/1q42a29bjw701v658l1wppj4k8hgvv76b4xxj10dk7c2rzjxp4kw.nar.zst
0939qsk7gf246p8vwj3jmlri3ad0d0dcz20p38xv7dk9nflxw6s7
$ # (should be 1fpzgy06x1fprdffidnnjjy1dm58gxjvih26nyvlgm0aay1j1hig)
$ 
$ # Uncompressed hash (should match `NarHash`):
$ nix-hash --type sha256 --flat --base32 <(zstdcat ~/Downloads/1q42a29bjw701v658l1wppj4k8hgvv76b4xxj10dk7c2rzjxp4kw.nar.zst)
1q42a29bjw701v658l1wppj4k8hgvv76b4xxj10dk7c2rzjxp4kw
$ # (should be 1gas028j4n2yial0csbcxzyfswwc8jb58is2x4mrblzx3zx5721y)
```
---

And of course, right as I finish typing that up, someone else posts pretty much the same thing. 😆 Oh well.
