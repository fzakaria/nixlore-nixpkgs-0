From: "augustomelo" <augustomelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vmware-guest: use fuse3 for vmblock mount
Date: Mon, 16 Nov 2026 11:53:32 +0000
Message-ID: <581265.c6915668467@nixpkgs.nixlore.dev>
In-Reply-To: <581265@nixpkgs.nixlore.dev>
References: <581265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581265#issuecomment-6915668467
X-GitHub-Login: augustomelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't the issue, the `fuse` points to `fuse3` since the `fuse2` was dropped. 

- https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/fuse/default.nix
- https://github.com/NixOS/nixpkgs/issues/526161


I updated it today and I think that I am facing the same issue (logs bellow). Also had a similar problem a couple of months ago and it fixed itself

- https://github.com/NixOS/nixpkgs/issues/536590


```
warning: the following units failed: run-vmblock\x2dfuse.mount
× run-vmblock\x2dfuse.mount - VMware vmblock fuse mount
     Loaded: loaded (/etc/systemd/system/run-vmblock\x2dfuse.mount; enabled; preset: ignored)
     Active: failed (Result: exit-code) since Mon 2026-11-16 11:42:42 WET; 1s ago
   Duration: 5d 23h 38min 20.399s
 Invocation: 2867d68e1ee64db9967125dfda0de3c5
      Where: /run/vmblock-fuse
       What: /nix/store/qsc374iijxh024sps39dvmfk6l7cxrmw-open-vm-tools-13.1.0/bin/vmware-vmblock-fuse
       Docs: https://github.com/vmware/open-vm-tools/blob/master/open-vm-tools/vmblock-fuse/design.txt
         IP: 0B in, 0B out
         IO: 308K read, 0B written
   Mem peak: 2.2M
        CPU: 3ms
nov 16 11:42:42 devbox systemd[1]: Mounting VMware vmblock fuse mount...
nov 16 11:42:42 devbox mount[1029989]: mount: /run/vmblock-fuse: wrong fs type, bad option, bad superblock on /nix/store/qsc374iijxh024sps39dvmfk6l7cxrmw-open-vm-tools-13.1.0/bin/vmware-vmblock-fuse, missing codepage or helper program, or other error.
nov 16 11:42:42 devbox mount[1029989]:        dmesg(1) may have more information after failed mount system call.
```
