From: "zackw" <zackw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: extra-utils (part of boot/stage-1) with xfs root partition
Date: Wed, 10 Sep 2025 23:23:38 +0000
Message-ID: <441269.c3276835032@nixpkgs.nixlore.dev>
In-Reply-To: <441269@nixpkgs.nixlore.dev>
References: <441269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441269#issuecomment-3276835032
X-GitHub-Login: zackw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How curious.  The `eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee` is presumably being emitted by [nuke-refs](https://github.com/NixOS/nixpkgs/blob/d43bbf46a7606d38052669e1062af22a06011515/pkgs/build-support/nuke-references/nuke-refs.sh#L25), which is run by the extra-utils builder [here](https://github.com/NixOS/nixpkgs/blob/d8c405df56e6edf170297a0cbcc6edc8a4f22771/nixos/modules/system/boot/stage-1.nix#L211). 

`fsck.xfs` is only being copied in the first place because [`modules/tasks/filesystems/xfs.nix`](https://github.com/NixOS/nixpkgs/blob/d43bbf46a7606d38052669e1062af22a06011515/nixos/modules/tasks/filesystems/xfs.nix) adds it to `boot.initrd.extraUtilsCommands`.  That module also adds a `sed` command to `boot.initrd.extraUtilsCommandsTest` specifically to patch up the `#!` line for fsck.xfs (even if nuke-refs hadn't mangled it, it needs to not refer to `/nix/store/cfqbabpc7xwg8akbcchqbq3cai6qq2vs-bash-5.2p37` as that won't be available in the initrd).  So presumably that command is working for you and not for me.

I checked the contents of `/nix/store/7n9rlgkdwqp7492f79qnh6kvjhzq2jdy-extra-utils.drv` and the `sed` command _does_ make it into the buildCommand:

```
if [ -z "" ]; then
# Make sure that the patchelf'ed binaries still work.
echo "testing patched programs..."
$out/bin/ash -c 'echo hello world' | grep "hello world"
$out/bin/mount --help 2>&1 | grep -q "BusyBox"

$out/bin/blkid -V 2>&1 | grep -q 'libblkid'
$out/bin/udevadm --version
$out/bin/dmsetup --version 2>&1 | tee -a log | grep -q "version:"
LVM_SYSTEM_DIR=$out $out/bin/lvm version 2>&1 | tee -a log | grep -q "LVM"


sed -i -e 's,^#!.*,#!'$out/bin/sh, $out/bin/fsck.xfs

fi
```

I'll attach the partially decoded .drv (`nix show derivation` output -- you'll need to pull out the buildCommand and decode all the \-escapes).  I have an idea for how to troubleshoot further ... but it involves tweaking stage-1.nix a bit.  Stay tuned.

[7n9rlgkdwqp7492f79qnh6kvjhzq2jdy-extra-utils.drv.json](https://github.com/user-attachments/files/22265251/7n9rlgkdwqp7492f79qnh6kvjhzq2jdy-extra-utils.drv.json)
