From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix_required_mounts.py::symlink_parents returns non-existent paths
Date: Sun, 08 Mar 2026 06:46:39 +0000
Message-ID: <497824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497824
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having trouble understanding this [`symlink_parents` function](https://github.com/NixOS/nixpkgs/blob/902def17058290d43414ead808eb7c6de113f02e/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py#L52-L61). I don't really know what "parents" means in this context. Whatever it's supposed to do, I'm guessing it's not supposed to return non-existent paths, but it does. For example:

```
$ python3
>>> import nix_required_mounts
>>> from pathlib import Path
>>> nix_required_mounts.symlink_parents(Path("/nix/store/0sqzgrx46b70cdcivn4n9axhmbiq1whi-libbpf-1.6.2/lib64"))
[PosixPath('/nix/store/0sqzgrx46b70cdcivn4n9axhmbiq1whi-libbpf-1.6.2/lib64/lib')]
```

However, `/nix/store/0sqzgrx46b70cdcivn4n9axhmbiq1whi-libbpf-1.6.2/lib64/lib` doesn't exist:

```
$ ls -alh /nix/store/0sqzgrx46b70cdcivn4n9axhmbiq1whi-libbpf-1.6.2/lib64
lrwxrwxrwx 1 root root 3 Dec 31  1969 /nix/store/0sqzgrx46b70cdcivn4n9axhmbiq1whi-libbpf-1.6.2/lib64 -> lib
```

I noticed this because this breaks nix's ability to set up a build sandbox on a machine where I've enabled nix-required-mounts:

```
$ nix-store --realize /nix/store/2814rf38lfnvbvgv9hp95kagjhaf421b-builder.pl.drv -vvv
...
executing pre-build hook '/nix/store/3ci8cgawyc3m477b6wm05718wdwy8brk-nix-required-mounts-0.0.1/bin/nix-required-mounts'
executing builder '/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/bash'
using builder args '-e /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh'
sandbox setup: bind mounting '/nix/store/8dlf4k23rc61vhbsrf4y2bn6d2x6vkh1-busybox-1.37.0/bin/busybox' to '/nix/store/2814rf38lfnvbvgv9hp95kagjhaf421b-builder.pl.drv.chroot/root/bin/sh'
...
sandbox setup: bind mounting '/nix/store/0sqzgrx46b70cdcivn4n9axhmbiq1whi-libbpf-1.6.2/lib64/lib' to '/nix/store/2814rf38lfnvbvgv9hp95kagjhaf421b-builder.pl.drv.chroot/root/nix/store/0sqzgrx46b70cdcivn4n9axhmbiq1whi-libbpf-1.6.2/lib64/lib'
lock released on '/nix/store/jin84i2lrd93d4974rx6g5azy72mxfl5-builder.pl.lock'
outer obtaining drv from '/nix/store/2814rf38lfnvbvgv9hp95kagjhaf421b-builder.pl.drv' and then building outputs * (all of them): goal destroyed
building of '/nix/store/2814rf38lfnvbvgv9hp95kagjhaf421b-builder.pl.drv^out' from in-memory derivation: goal destroyed
killing all processes running under uid '872415232'
building of '/nix/store/2814rf38lfnvbvgv9hp95kagjhaf421b-builder.pl.drv' from in-memory derivation: goal destroyed
error:
       … while setting up the build environment

       error: getting attributes of path '/nix/store/0sqzgrx46b70cdcivn4n9axhmbiq1whi-libbpf-1.6.2/lib64/lib': No such file or directory
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/497824
