From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: extra-utils (part of boot/stage-1) with xfs root partition
Date: Wed, 10 Sep 2025 22:44:43 +0000
Message-ID: <441269.c3276763361@nixpkgs.nixlore.dev>
In-Reply-To: <441269@nixpkgs.nixlore.dev>
References: <441269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441269#issuecomment-3276763361
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's very weird. I even get the same drv filename `/nix/store/xwxq3f7bc80923gpcxdr593nnqkgq6s3-nixos-system-nixos-25.05.20250909.d179d77.drv` and `/nix/store/7n9rlgkdwqp7492f79qnh6kvjhzq2jdy-extra-utils.drv` as you. I even tried lix 2.93.3 as you are using.

I had a spare semi-fresh arch VM laying around, so I ran the same build on there, and even that one succeeded (both nix and lix after `nix store gc`), so I don't think it's because you are not on NixOS.

That last command you ran though:
```ShellSession
$ head -n1 /nix/store/xg844kk2mgkhbnzsj8zp1ng70nbb0sx6-xfsprogs-6.13.0-bin/bin/fsck.xfs \
$          /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/fsck.xfs
==> /nix/store/xg844kk2mgkhbnzsj8zp1ng70nbb0sx6-xfsprogs-6.13.0-bin/bin/fsck.xfs <==
#!/nix/store/cfqbabpc7xwg8akbcchqbq3cai6qq2vs-bash-5.2p37/bin/sh -f

==> /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/fsck.xfs <==
#!/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/sh
```
