From: "ravi-arnan" <ravi-arnan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima: find virtiofsd for `mountType: virtiofs` on Linux
Date: Sun, 23 Aug 2026 16:01:30 +0000
Message-ID: <555286.c5386938127@nixpkgs.nixlore.dev>
In-Reply-To: <555286@nixpkgs.nixlore.dev>
References: <555286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555286#issuecomment-5386938127
X-GitHub-Login: ravi-arnan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right that it is separate, and thanks for taking it to
[lima-vm/lima#2152](https://github.com/lima-vm/lima/issues/2152). I reproduced it on this branch and
tracked down the cause, [written up there in full](https://github.com/lima-vm/lima/issues/2152#issuecomment-5386933378).
Short version:

lima runs virtiofsd unprivileged under its default `--sandbox=namespace`, and that namespace maps
exactly one uid and one gid, the **host** user's. But lima's generated `cloud-config.yaml` sets the
guest user's `uid` and never its `gid`, so cloud-init gives the guest user a per-user group at gid
1000. On NixOS your primary group is `users`, gid 100, so the guest's gid 1000 is unmapped, and
virtiofsd cannot assume the caller's credentials to create an inode. Switching to an unmapped id
inside a user namespace returns `EINVAL`, which is the error your guest renders as "Invalid input".

That is why the failure is narrower than it looks: reads, appends, truncating writes, chmod, utimes
and unlink all work, and only `create`, `mkdir` and `symlink` fail. A/B on one instance, same daemon
and same mount, only the caller's primary gid changing:

```
$ limactl shell vfsw -- touch /home/ravi/vfstest/a                     # gid 1000, unmapped
touch: /home/ravi/vfstest/a: Invalid argument
$ limactl shell vfsw -- sudo -u ravi -g users touch /home/ravi/vfstest/b   # gid 100, mapped, works
```

So this is not something nixpkgs can package around, and it is not specific to NixOS either, beyond
NixOS being the case where the two gids never coincide: on a Debian or Ubuntu host, where the user's
primary group is also gid 1000, it matches by accident and writes work. The fix belongs in lima. I
have offered to send a PR there.

On this PR: it only changes where lima *looks* for virtiofsd, which your own result confirms from the
other side, since your workaround finds it a completely different way and hits the same wall. Worth
saying plainly though that I validated this against the default `writable: false` home mount, where
writes fail with `EROFS` exactly as they should, and that is why the bug never surfaced while I was
testing the packaging fix. Thank you for the review and for catching it.
