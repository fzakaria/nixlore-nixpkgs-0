From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sd-card: expand-root-partition - rely directly upon the kernel
Date: Fri, 04 Dec 2026 15:15:32 +0000
Message-ID: <590509.c7415581602@nixpkgs.nixlore.dev>
In-Reply-To: <590509@nixpkgs.nixlore.dev>
References: <590509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590509#issuecomment-7415581602
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hit this issue on a different configuration with a RPi4, and the fix solved my problem.
```nix
  systemd.services.expand-root-partition.script = mkForce ''
    rootPart=$(${pkgs.util-linux}/bin/findmnt -n -o SOURCE /)
    bootDevice=$(${pkgs.util-linux}/bin/lsblk -npo PKNAME "$rootPart")
    partNum=$(< "/sys/class/block/''${rootPart##*/}/partition")

    echo ",+," | ${pkgs.util-linux}/bin/sfdisk -N"$partNum" --no-reread "$bootDevice"
    ${pkgs.parted}/bin/partprobe
    ${pkgs.e2fsprogs}/bin/resize2fs "$rootPart"
  '';
```
