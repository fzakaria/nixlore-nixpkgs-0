From: "vnghia" <vnghia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/libvirtd: Dependency failure for libvirt legacy monolithic daemon.
Date: Mon, 10 Aug 2026 06:03:12 +0000
Message-ID: <501336.c5236476181@nixpkgs.nixlore.dev>
In-Reply-To: <501336@nixpkgs.nixlore.dev>
References: <501336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501336#issuecomment-5236476181
X-GitHub-Login: vnghia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I finally found the root cause. The root cause is generating systemd secret happens very very early in the boot sequence. So for anyone who is using impermanence, that process happens before the mounting back of `/etc/machine-id` from the persistent storage <- so here you are overwriting a newly created `/etc/machine-id`.

As I am using impermanence and btrfs, I have improvised my setup to something like this. This happens at initrd so it will ensure that the machine-id is copied backed ASAP for other services to use.
```
        boot.initrd.systemd.services.btrfs-impermanence = {
		  ...
          script = ''
            mkdir -p /btrfs

            # We first mount the btrfs root to /btrfs
            # so we can manipulate btrfs subvolumes.
            mount -o subvol=/ /dev/mapper/cryptroot /btrfs

            timestamp=$(date --date="@$(stat -c %Y /btrfs/@root)" "+%Y-%m-%-d-%H-%M-%S")
			...

            delete_subvolume_recursively /btrfs/@root
            btrfs subvolume create /btrfs/@root

            # Copy back /etc/machine-id from the old snapshot to the new one
            mkdir -p /btrfs/@root/etc
            cp "/btrfs/@snapshots/@root/$timestamp/etc/machine-id" /btrfs/@root/etc/machine-id
          '';
```
Edit: no not working. it only works on the very first boot after removing the `/var/lib/libvirt/secrets/secrets-encryption-key` and then the error comes back :/

Edit 2: After some experiment, I don't think the problem is related to `/etc/machine-id`
