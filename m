From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: work around bcachefs mount failures
Date: Sun, 12 Oct 2025 23:05:35 +0000
Message-ID: <451444.c3395449330@nixpkgs.nixlore.dev>
In-Reply-To: <451444@nixpkgs.nixlore.dev>
References: <451444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451444#issuecomment-3395449330
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hm, it's noteworthy that this doesn't help with systemd initrd (`boot.initrd.systemd.enable = true;`). But my advice for systemd initrd users has been for quite a while now to do something like:

```nix
fileSystems."/" = {
  device = "UUID=...";
  fsType = "bcachefs";
  options = [
    "x-systemd.wants=/dev/disk/by-id/some-disk-specific-id-1"
    "x-systemd.wants=/dev/disk/by-id/some-disk-specific-id-2"
  ];
};
```

Which basically tells systemd to wait for each individual separate disk before trying to mount. Ideally, we'd have something similar in scripted initrd, where we actually indicate the list of disks to wait for rather than "retrying" repeatedly.
