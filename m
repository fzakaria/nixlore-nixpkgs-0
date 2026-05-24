From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: use (u)mount binaries from /run/wrappers/bin/
Date: Sun, 24 May 2026 17:11:45 +0000
Message-ID: <523349.c4529439658@nixpkgs.nixlore.dev>
In-Reply-To: <523349@nixpkgs.nixlore.dev>
References: <523349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523349#issuecomment-4529439658
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LordGrimmauld @eclairevoyant I pushed a better solution which should work on NixOS stage1, NixOS stage2 and non-NixOS systems.

I only wrapped `umount` and not `mount` because luckily `mount` already does a similar thing when fuse is used by calling `fusermount3` which is SUID enabled.

It probably means that non-fuse user mounts defined in `/etc/fstab` will still not be able to be mounted by systemd user mounts. I didn't test it, but that would still be a NixOS specific bug. The fix would be to do the exact same wrapping for the `mount` binary.

This PR can easily be tried by using this code:

```nix
systemd.package = pkgs.systemd.overrideAttrs (oldAttrs: {
    mesonFlags = let
      umount-wrapped = pkgs.writeScript "umount-wrapped" ''
      #!/bin/sh
      [ -k /run/wrappers/bin/umount ] && exec /run/wrappers/bin/umount "$@"
      [ -k /usr/bin/umount ] && exec /usr/bin/umount "$@"
      exec "${lib.getOutput "mount" pkgs.util-linux}/bin/umount" "$@"
    '';
    in map (f:
      if lib.hasPrefix "-Dumount-path=" f then "-Dumount-path=${umount-wrapped}"
      else f
    ) oldAttrs.mesonFlags;
  });
```

I can confirm it fixes the issue on my system.
