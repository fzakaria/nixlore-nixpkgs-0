From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bubblewrap: 0.12.0 -> 0.13.0
Date: Tue, 29 Sep 2026 09:03:10 +0000
Message-ID: <565894.c5887063945@nixpkgs.nixlore.dev>
In-Reply-To: <565894@nixpkgs.nixlore.dev>
References: <565894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565894#issuecomment-5887063945
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Dependencies:
> 
> Linux kernel headers with __NR_pivot_root (Linux 2.3.41+) are required at build-time on all architectures (https://github.com/containers/bubblewrap/pull/789).
> 
> If compiled with -Dassume_kernel=5.12.0 or newer, then a kernel with the mount_setattr syscall is required at runtime, and kernel headers with __NR_mount_setattr are required at build-time on most architectures. On the x86_64, i386 and aarch64 architectures, a fallback is provided to be able to compile with pre-5.12 kernel headers. (https://github.com/containers/bubblewrap/pull/756, https://github.com/containers/bubblewrap/pull/785)

> Enhancements:
> 
> On kernels that support it (5.12+), use mount_setattr() to remount filesystems with ro, nodev and/or nosuid. (https://github.com/containers/bubblewrap/pull/756)

The current lowest supported kernel versions in nixpkgs are 5.10 and 5.15 as lts versions: https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/kernel/kernels-org.json

Since all but one kernel version here are 5.12 or newer should we add this compile flag "-Dassume_kernel=5.12.0"?
Or if it should work for all kernel versions, can we detect the current kernel version and add the flag conditionally?

Adding @vcunat for feedback, since you wrote the following in the last update PR:
> I don't think we want to assume kernel versions. It seems better to keep the package more universal. It might be used even outside NixOS.
