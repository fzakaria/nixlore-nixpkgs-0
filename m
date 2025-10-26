From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: 9.7 -> 9.8
Date: Sun, 26 Oct 2025 06:22:43 +0000
Message-ID: <445644.c3448054627@nixpkgs.nixlore.dev>
In-Reply-To: <445644@nixpkgs.nixlore.dev>
References: <445644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445644#issuecomment-3448054627
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed serious regression running cp command inside lxd container, backend storage is zfs:

```
$ du -sh /nix/store/21xqm1psg4sw2xrpyzcpvr6nxhpqnfn5-fe-modules-144.0.0/node_modules
888M    /nix/store/21xqm1psg4sw2xrpyzcpvr6nxhpqnfn5-fe-modules-144.0.0/node_modules

$ time /nix/store/xbp2j3z0lhizr5vvzff4dgdcxgs8i2w7-coreutils-9.7/bin/cp -r /nix/store/21xqm1psg4sw2xrpyzcpvr6nxhpqnfn5-fe-modules-144.0.0/node_modules test1

real    0m10.617s
user    0m0.216s
sys     0m9.949s
$ time /nix/store/xs8scz9w9jp4hpqycx3n3bah5y07ymgj-coreutils-9.8/bin/cp -r /nix/store/21xqm1psg4sw2xrpyzcpvr6nxhpqnfn5-fe-modules-144.0.0/node_modules test2

real    6m15.300s
user    0m0.287s
sys     6m14.338s
```

upstream issue: https://github.com/coreutils/coreutils/issues/122
