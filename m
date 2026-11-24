From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/udisks2: systemd hardening
Date: Tue, 24 Nov 2026 00:41:06 +0000
Message-ID: <550777.r6031849151@nixpkgs.nixlore.dev>
In-Reply-To: <550777@nixpkgs.nixlore.dev>
References: <550777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550777#pullrequestreview-6031849151
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think you can fix the stuck CI by rebasing. also there are a few regressions with this change


| Feature | With this PR | Cause |
|---|---|---|
| Format with `take-ownership` (GNOME Disks and COSMIC set it) | the filesystem is created, but the call fails with `Error changing ownership of /run/udisks2/temp-mount-… to uid=1000 and gid=100: Operation not permitted` | `CAP_CHOWN` is not in the bounding set. After the `chown`, udisks calls `chmod 0700`, which needs `CAP_FOWNER`. |
| `Swapspace.Start` and `Stop` | udisksd is killed: `status=31/SYS`, audit `syscall=167` (`swapon`) and `syscall=168` (`swapoff`) | `@swap` is part of `@privileged`, and the filter never adds it back |
| Format with `encrypt.passphrase` (LUKS) | udisksd is killed: audit `syscall=141`, backtrace in `setpriority` | `setpriority` is part of `@resources`. libcryptsetup calls it in `lib/utils.c` while it formats |
| SMART on SATA disks | housekeeping fails with `SGIO v3 ioctl failed (v4 not supported): Operation not permitted` | `SG_IO` needs `CAP_SYS_RAWIO` |

adding these fixes them

```nix
CapabilityBoundingSet = [
  "CAP_SYS_ADMIN" # Needed for mount(2) and umount(2)
  "CAP_CHOWN" # Format with take-ownership
  "CAP_FOWNER" # Format with take-ownership
  "CAP_SYS_RAWIO" # SG_IO for SMART
];
SystemCallFilter = [
  "@system-service"
  "~@privileged @resources"
  "@chown @mount @swap setpriority"
];
SystemCallErrorNumber = "EPERM";
```
