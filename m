From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: fix missing systemd-udev-settle dependency
Date: Tue, 09 Jun 2026 03:29:52 +0000
Message-ID: <529602.r4455028836@nixpkgs.nixlore.dev>
In-Reply-To: <529602@nixpkgs.nixlore.dev>
References: <529602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529602#pullrequestreview-4455028836
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It is extremely unlikely that this is the right solution to your problem. You should identify what was causing that mount unit to fail. If there's a NixOS bug *there*, that's something we can fix. Unfounded claims that `systemd-udev-settle.service` have anything to do with it are not reasons to bring that back.

In fact, it's odd that something like `var-lib-forgejo.mount` failing is fixed by delaying the start of `zfs-mount.service`. It makes me wonder if you've got `mountpoint=/var/lib/forgejo` on a dataset while also having that dataset listed in `fileSystems`, which is an invalid configuration.

```
fileSystems."/var/lib/forgejo" = {
  device = "pool/forgejo";
  fsType = "zfs";
  options = [ "zfsutil" ];
};
```

Having this at the same time that `zfs get mountpoint pool/forgejo` says `mountpoint=/var/lib/forgejo` would be an invalid configuration, and the failure you're experiencing is not a surprising consequence of that configuration. If that's your situation, then your solution should be to remove the conflict by choosing *either* `mountpoint=/var/lib/forgejo` *or* `fileSystems."/var/lib/forgejo"`, not to add `udevadm settle` back into the mix.
