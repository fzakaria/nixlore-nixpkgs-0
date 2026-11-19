From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: improve forceImportRoot docs
Date: Thu, 19 Nov 2026 14:23:37 +0000
Message-ID: <590151.c7011876267@nixpkgs.nixlore.dev>
In-Reply-To: <590151@nixpkgs.nixlore.dev>
References: <590151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590151#issuecomment-7011876267
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @adamcstephens what's a non-NixOS-only option? We're in a NixOS option description here.

I'm well aware. My point here was to call out this is a behavior that diverges from upstream and *every other distro*. I don't feel strongly about this.

> I think it should definitely say

I don't think we should explain and try to enumerate the upstream why behind this. Options don't need to explain all of upstream's reasoning behind their decisions. How about skipping this entire why and linking this instead. https://openzfs.github.io/openzfs-docs/Basic%20Concepts/Operations/Boot%20Process.html

> "... OK, why? My other FS don't need this." 

ZFS isn't another FS and I don't agree it's the job of a NixOS option description to describe why and in what scenarios upstream was designing for. It's not necessary to explain to users why nginx and traefik configs are different and the same should hold for ZFS and ext4.

We don't have official documentation for how to set up a root filesystem with ZFS so I think it's fair to put responsibility on users for learning and understanding of ZFS behaviors outside of the option description. The two locations I found (upstream and our wiki) both document using `networking.hostId` which avoids users even looking at this option (and is required by [this assertion](https://github.com/NixOS/nixpkgs/blob/04906337b6d53e8bb0eaf0470ae9f070a4d4eb55/nixos/modules/tasks/filesystems/zfs.nix#L673-L676)).
