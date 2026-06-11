From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vmTools: fix `img` collision with pkgs.img, add `kernelModules` arg
Date: Thu, 11 Jun 2026 17:40:03 +0000
Message-ID: <530764.c4683294633@nixpkgs.nixlore.dev>
In-Reply-To: <530764@nixpkgs.nixlore.dev>
References: <530764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530764#issuecomment-4683294633
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pulled the branch locally and ran it through its paces. `tests.vmTools.buildHelloInVM`, `nixosTests.bootspec.basic`, an `extractFs` round-trip, and eval of both ZFS image builders  (`amazonImageZfs` and the OpenStack image) all pass, and the new error message for a target-less kernel reads nicely.

While poking around I noticed the split missed a couple of spots that still point at kernel for modules: the `MODULE_DIR` export in `stage2Init` (which backs `/proc/sys/kernel/modprobe` and any explicit modprobe inside the VM) and the `/lib` symlinks in `extractFs`/`extractMTDfs`. That meant running `modprobe zfs` inside `runInLinuxVM` with a zfs-containing kernelModules tree fails with `FATAL: Module zfs not found`, because it's looking in the plain kernel's module dir. Before 31d1d80b3fb5 this worked, since the aggregate tree was kernel. Pointing those three references at kernelModules fixes it.

I pushed two commits to your branch: the fix above, and a 26.11 release note covering the `img` to `kernelImage` rename and the new `kernelModules` argument, since out-of-tree users passing `img` will hit an "unexpected argument" error.
