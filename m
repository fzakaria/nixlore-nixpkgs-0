From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: 20.2.3 -> 20.2.4
Date: Thu, 20 Aug 2026 20:16:23 +0000
Message-ID: <554686.c5361173637@nixpkgs.nixlore.dev>
In-Reply-To: <554686@nixpkgs.nixlore.dev>
References: <554686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554686#issuecomment-5361173637
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ooookay, so for everyone else upgrading a manually managed cluster:

- OSDs actually store their secrets on the block device, meaning you'll have to [rotate that on the OSD itself too](https://github.com/ceph/ceph/blob/bae731c1d0e3e5dbe8f2da26e590cb5845bb9308/src/tools/contrib/ceph-migrate-bluestore.bash#L336)
- lockbox secrets are also on the block device, but on the LV in the tags (`lvchange --addtag ceph.cephx_lockbox_secret=`, and `--deltag` the old one)
- MONs can be rotated as per the upstream instructions, same for client keys
- MDSs, MGRs, and RGWs seem to be very chill and just go with the rotation (if you don't mess up otherwise >.<)

"oneliner" I used for my stuff
This definitely needs adjustment to work on other people's setups because I'm doing a lot of sandboxing which means paths are kind off a lot of the time, however a lot of it should be easy to reuse. It rotates OSD and lockbox keys.
```bash
sudo ceph-volume lvm list --format json | jq -r '"ceph auth get client.bootstrap-osd -o /etc/ceph/ceph.client.bootstrap-osd.keyring", "btrfs subvol create /var/lib/ceph/osd", (.[][] | @sh "systemctl stop ceph-osd-\(.tags["ceph.osd_id"]).service", @sh "ceph-volume lvm activate --no-systemd \(.tags["ceph.osd_id"]) \(.tags["ceph.osd_fsid"])", @sh "ceph auth rotate osd.\(.tags["ceph.osd_id"])", @sh "ceph-bluestore-tool --dev /var/lib/ceph/osd/ceph-\(.tags["ceph.osd_id"])/block --command set-label-key --key osd_key --value \"$(sudo ceph auth get-key osd.\(.tags["ceph.osd_id"]))\"", @sh "ceph-volume lvm deactivate \(.tags["ceph.osd_id"]) \(.tags["ceph.osd_fsid"])", @sh "lvchange --deltag ceph.cephx_lockbox_secret=\(.tags["ceph.cephx_lockbox_secret"]) \(.path)", @sh "ceph auth rotate client.osd-lockbox.\(.tags["ceph.osd_fsid"])", @sh "lvchange --addtag \"ceph.cephx_lockbox_secret=$(ceph auth get-key client.osd-lockbox.\(.tags["ceph.osd_fsid"]))\" \(.path)", @sh "systemctl start ceph-osd-\(.tags["ceph.osd_id"]).service"), "btrfs subvol del /var/lib/ceph/osd", "rm /etc/ceph/ceph.client.bootstrap-osd.keyring"' | sudo sh -e
```
