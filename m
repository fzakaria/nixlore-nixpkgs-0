From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdxgen: Prune deps before installation
Date: Wed, 21 Oct 2026 20:13:59 +0000
Message-ID: <576671.c6325551722@nixpkgs.nixlore.dev>
In-Reply-To: <576671@nixpkgs.nixlore.dev>
References: <576671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576671#issuecomment-6325551722
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ ls -ld result-*
lrwxrwxrwx - rithvij 22 Oct 01:23 result-aft -> /nix/store/k05rs4jh1bd3br0dnkwllqzil64ljn62-cdxgen-13.0.1
lrwxrwxrwx - rithvij 22 Oct 01:25 result-bef -> /nix/store/0n2v2xxmfdyln1yaicsn7brf86yd1lzn-cdxgen-13.0.1
$ nix run .#dix -- ./result-bef ./result-aft
<<< /nix/store/0n2v2xxmfdyln1yaicsn7brf86yd1lzn-cdxgen-13.0.1
>>> /nix/store/k05rs4jh1bd3br0dnkwllqzil64ljn62-cdxgen-13.0.1

CHANGED
[C.] cdxgen -96.8 MiB

PATHS: 37 -> 37 (+1, -1)
SIZE: 645 MiB -> 549 MiB
DIFF: -96.8 MiB
```
Thanks, this is what I observe on 140af6d7eef962d6d20f583d0148415e87a2c457
