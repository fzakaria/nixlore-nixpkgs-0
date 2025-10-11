From: "usovalx" <usovalx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Add /run/wrappers/bin to the script PATH. Some commands (e.g. smart) rely on being able to run sudo
Date: Sat, 11 Oct 2025 19:46:17 +0000
Message-ID: <450151.c3393619513@nixpkgs.nixlore.dev>
In-Reply-To: <450151@nixpkgs.nixlore.dev>
References: <450151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450151#issuecomment-3393619513
X-GitHub-Login: usovalx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I haven’t had a chance to look at it yet myself, but from the code I’m still a bit unsure why this is needed. The paths are being prepended to your existing PATH, which I would expect to already have /run/wrappers.

As I mentioned above - ZFS (zpool specifically) sanitizes PATH when it's calling helper scripts. Here is corresponding code from ZFS:
https://github.com/openzfs/zfs/blob/master/lib/libzfs/libzfs_util.c#L2275-L2292
https://github.com/openzfs/zfs/blob/master/lib/libzfs/libzfs_util.c#L2306

You can confirm it as well by stracing it: 
```
> strace -f -e execve -v -s 1000 zpool status -c smart |& grep zpool.d/smart

[pid 66958] execve("/etc/zfs/zpool.d/smart", ["/etc/zfs/zpool.d/smart"], ["PATH=/bin:/sbin:/usr/bin:/usr/sbin", "POOL_NAME=ztank",  .....
```
Notice custom path it uses when it launches the script: `PATH=/bin:/sbin:/usr/bin:/usr/sbin`.

Alternative approach - remove all of the patching of PATHs in the scripts themselves, and fix the path sanitization in the C code instead. As far as I'm concerned, I think that approach is more correct, but also more intrusive.
If you want, I can try to prep the path for C-code instead.
