From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zxtune: 5101 -> 5112, unbreak
Date: Sat, 03 Oct 2026 23:27:09 +0000
Message-ID: <569966.c5974588795@nixpkgs.nixlore.dev>
In-Reply-To: <569966@nixpkgs.nixlore.dev>
References: <569966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569966#issuecomment-5974588795
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the latest bot pr was a year ago: 
* https://github.com/NixOS/nixpkgs/pull/423521

is there an official github mirror?

w.r.t. the config:
```
$ nix-instantiate --arg config '{zxtune.withQt=true;}' . -A zxtune
/nix/store/hmbs1ylzynwavxag26kcgca938pbxg8f-zxtune-5112.drv
$ nix-instantiate --arg config '{zxtune.withQt=false;}' . -A zxtune
/nix/store/n49myrxk0rkb30d98zijs82zy40f1h96-zxtune-5112.drv
```
Some attributes of the config is type checked, but it's not exhaustive. If you don't like this pattern we can revert it. :)

The `or` operator is not a logical or, that would be `||`. The `or` operator is a fallback when accessing a missing attribute.
