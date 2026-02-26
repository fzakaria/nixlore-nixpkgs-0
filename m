From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: fix --no-build-output for build-image with flakes
Date: Thu, 26 Feb 2026 10:05:15 +0000
Message-ID: <494121.c3965540660@nixpkgs.nixlore.dev>
In-Reply-To: <494121@nixpkgs.nixlore.dev>
References: <494121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494121#issuecomment-3965540660
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. Fixes my use-case:

```shell
$ rm -f result && nix run 'github:nixos/nixpkgs/606d1be5f7dc2833e7173ca03200a620dd0727ad#nixos-rebuild-ng' -- build-image --no-build-output --image-variant virtualbox --flake './#base'
building the system configuration...
Done. The disk image can be found in /nix/store/csgbi1rx7v5ic3kpi91lp3qw21h65qjf-nixos-ova-virtualbox-25.11.20251130.8bb5646-vendor-034b31b-x86_64-linux/base-25.11.20251130.8bb5646-vendor-034b31b-x86_64-linux.ova

$ ls result
ls: cannot access 'result': No such file or directory
```

Thank you!
