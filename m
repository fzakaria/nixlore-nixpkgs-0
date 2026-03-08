From: "smaeul" <smaeul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/zfs: Periodic hangs due to cachefile write failures with read-only /etc
Date: Sun, 08 Mar 2026 16:30:58 +0000
Message-ID: <490829.c4019424988@nixpkgs.nixlore.dev>
In-Reply-To: <490829@nixpkgs.nixlore.dev>
References: <490829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490829#issuecomment-4019424988
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm only aware of one supported way of making /etc read-only, which is the method I'm using, so a first pass at auto detection could be `config.system.etc.overlay.enable && !config.system.etc.overlay.mutable`.

Yes, some people may want to put `zpool.cache` in a different directory (like under `/var`). Personally, I prefer not to have a cache file at all, because ZFS scanning for disks works reliably, and it avoids the cache possibly getting out of sync after rearranging disks. Since `zpool.cache` is not added to the initrd, it cannot be used when importing the root pool anyway. (And we do not use `zpool import -c`, so the cache file may not be read from at all.) Making the option take a path string would cover both ways; I would just set the path to `"none"`.

If we wanted to be maximally generic, we could take an attribute set and generate `-okey=value` arguments from it. Maybe something like:

```nix
lib.mapAttrsToList
  (prop: value: "-o${prop}=${value}")
  (cfgZfs.import.properties // cfgZfs.pools.${pool}.import.properties)
```

I am fine with doing something specific for `cachefile` as well, in which case your suggested option name looks good.
