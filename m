From: "kj" <kj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: support zfs-mount-generator
Date: Thu, 07 May 2026 17:03:21 +0000
Message-ID: <517731.c4399258757@nixpkgs.nixlore.dev>
In-Reply-To: <517731@nixpkgs.nixlore.dev>
References: <517731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517731#issuecomment-4399258757
X-GitHub-Login: kj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interesting. I normally let zfs mount anything besides /, /nix, but I can see how some would prefer using systemd for this.

Yeah I was mainly going by the warnings about mount ordering in:

- https://wiki.archlinux.org/title/Install_Arch_Linux_on_ZFS#System_datasets
- https://openzfs.github.io/openzfs-docs/Getting%20Started/Debian/Debian%20Trixie%20Root%20on%20ZFS.html ('Fix filesystem mount ordering')

So I don't know if that's a problem here (although it makes sense to me that it could be), as I haven't tried with just `zfs-mount.service` managing everything. Before zfs-mount-generator I was just using `fileSystems` and disabling `zfs-mount.service` (as recommended in the [NixOS Wiki](https://wiki.nixos.org/wiki/ZFS#ZFS_conflicting_with_systemd)), which lets systemd-fstab-generator handle the ordering of any other ZFS mounts but means I need to specify every dataset explicitly in `fileSystems` or they won't mount at boot. So zfs-mount-generator makes everything feel nice and 'native'.

> Is it possible to extend or add a nixos test for this capability?

I'll give it a look!
