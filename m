From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: extra-utils (part of boot/stage-1) with xfs root partition
Date: Thu, 11 Sep 2025 08:09:17 +0000
Message-ID: <441269.c3279072088@nixpkgs.nixlore.dev>
In-Reply-To: <441269@nixpkgs.nixlore.dev>
References: <441269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441269#issuecomment-3279072088
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we're both looking at the same `buildCommand`:
```ShellSession
$ diff <(nix derivation show /nix/store/7n9rlgkdwqp7492f79qnh6kvjhzq2jdy-extra-utils.drv) Downloads/7n9rlgkdwqp7492f79qnh6kvjhzq2jdy-extra-utils.drv.json

$ nix derivation show /nix/store/7n9rlgkdwqp7492f79qnh6kvjhzq2jdy-extra-utils.drv | jq -r 'to_entries | .[0].value.env.buildCommand' | tail -n16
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
Edit: This sed command is an [ancient trick](https://github.com/NixOS/nixpkgs/commit/6af26254ad5601a8a25717b53dea4ff21ada61bc), and other filesystems don't do it, because they all have symlinks, not shell scripts, for their `fsck` progs. No reason for it to fail to my understanding though...
