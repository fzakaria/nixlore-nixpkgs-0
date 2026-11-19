From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: improve forceImportRoot docs
Date: Thu, 19 Nov 2026 00:09:17 +0000
Message-ID: <590151.r5967205764@nixpkgs.nixlore.dev>
In-Reply-To: <590151@nixpkgs.nixlore.dev>
References: <590151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590151#pullrequestreview-5967205764
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for following up!

I didn't understand you'd include the full comment, and I think this is a bit long and buries the lede.  
Here's what I had come up with in parallel:

> Forcibly import the ZFS root pool(s) during early boot (`zpool import -f`).
>
> It is highly recommended to keep this option disabled as it bypasses ZFS safeguards.
>
> Instead of enabling this option, if NixOS fails to boot because a pool was "previously in use
> from another system", you can boot once with the `zfs_force=1` kernel parameter
> (e.g. added interactively in your bootloader menu).
> You should only need to use `zfs_force=1` if the pool was last imported by a different host (see {option}`networking.hostId`).
> This can happen after using the pool from a different host (e.g. a live ISO) and forgetting to export it (see {manpage}`zfs-export(1)`).

---

I think improving the docs is good. Additionally, I'm in favor of fully removing this in the next NixOS cycle as I can't come up with any use case for having this enabled all the time.  
The only close to be use-case is sharing a pool, which you'd better be served by always exporting on shutdown, to keep this safety mechanism functional.
