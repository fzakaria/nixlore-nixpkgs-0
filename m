From: "nwf" <nwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linux_6_12
Date: Sat, 21 Feb 2026 05:22:57 +0000
Message-ID: <492672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492672
X-GitHub-Login: nwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

Build a Linux kernel as per the `lib.systems.examples.pogoplug4` configuration, or one that uses the `multi_v5_defconfig` kernel configuration, or, more generally, one that doesn't set `CONFIG_SMP`, with `linux_6_12` at or after `6.12.64` (more specifically, anything containing the commit [`e61f636cc31042b717a46f6937a2dfaf21f45c91`](https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?id=e61f636cc31042b717a46f6937a2dfaf21f45c91)).

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
linux-armv5tel-unknown-linux-gnueabi>   LD      .tmp_vmlinux1
linux-armv5tel-unknown-linux-gnueabi> /nix/store/cn2gkcaa5kfgzjah31c0qlifv9y4yqg5-armv5tel-unknown-linux-gnueabi-binutils-2.44/bin/armv5tel-unknown-linux-gnueabi-ld: kernel/sched/build_policy.o: in function `scx_ops_disable_workfn':
linux-armv5tel-unknown-linux-gnueabi> /build/linux-6.12.74/build/../kernel/sched/ext.c:4746:(.text+0x704c): undefined reference to `stop_sched_class'
linux-armv5tel-unknown-linux-gnueabi> /nix/store/cn2gkcaa5kfgzjah31c0qlifv9y4yqg5-armv5tel-unknown-linux-gnueabi-binutils-2.44/bin/armv5tel-unknown-linux-gnueabi-ld: kernel/sched/build_policy.o: in function `atomic_set':
linux-armv5tel-unknown-linux-gnueabi> /build/linux-6.12.74/build/../include/linux/atomic/atomic-instrumented.h:69:(.text+0x11c6c): undefined reference to `stop_sched_class'
linux-armv5tel-unknown-linux-gnueabi> make[2]: *** [../scripts/Makefile.vmlinux:34: vmlinux] Error 1
```

### Additional context

A possible fix is to follow along with the other references to `stop_sched_class`, thus:
```
diff --git a/kernel/sched/ext.c.orig b/kernel/sched/ext.c
index 9f03255..9a3e5b2 100644
--- a/kernel/sched/ext.c.orig
+++ b/kernel/sched/ext.c
@@ -1059,8 +1059,10 @@ static struct scx_dispatch_q *find_user_dsq(u64 dsq_id)
 
 static const struct sched_class *scx_setscheduler_class(struct task_struct *p)
 {
+#ifdef CONFIG_SMP
 	if (p->sched_class == &stop_sched_class)
 		return &stop_sched_class;
+#endif
 
 	return __setscheduler_class(p->policy, p->prio);
 }
```

### System metadata

 - system: `"powerpc64le-linux"`
 - host os: `Linux 6.12.17-powerpc64le-64k, NixOS, 26.05 (Yarara), 26.05pre-git`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.0
System type: powerpc64le-linux
Additional system types: aarch64-linux, armv5tel-linux, armv6l-linux, armv7a-linux, armv7l-linux, x86_64-linux
Features: gc, signed-caches
System configuration file: /dozer/nwf/src/nixos/nwf/nix.conf
User configuration files: /home/nwf/.config/nix/nix.conf:/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/p0zf2yhwmls3x7fihvwl5xhx8zw7dah5-lix-2.95.0-pre-20260207_b983c1533653/share`
 - nixpkgs: `not found`

### Notify maintainers

@thoughtpolice @alyssais @K900 @Ma27 @zowoq

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/492672
