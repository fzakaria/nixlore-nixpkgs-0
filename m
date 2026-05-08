From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zswap: init module
Date: Fri, 08 May 2026 03:12:48 +0000
Message-ID: <470366.c4403008820@nixpkgs.nixlore.dev>
In-Reply-To: <470366@nixpkgs.nixlore.dev>
References: <470366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470366#issuecomment-4403008820
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was messing around with this, and noticed a potential issue, but realized that it's likely a case of the fix being worse than the issue. Basically, I noticed that, since the `boot.kernel.sysfs` values are only set when `boot.zswap.enable` is true, you can't correctly switch from a config with zswap on to one with zswap off. I tried experimenting with making the `boot.kernel.sysfs` changes unconditional, but then realized that could break configs that manually set `boot.kernelParams` to enable zswap, but don't touch `boot.kernel.sysfs`. Considering that `boot.kernel.sysfs` also can't correctly set the zpool parameter (since `/sys/module/zswap/parameters/zpool` doesn't actually exist), this is probably just a matter of being a limitation of this system.
