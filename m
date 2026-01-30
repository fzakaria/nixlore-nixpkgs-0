From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchPnpmDeps: fetcherVersion 3 hash is not consistent on github actions runners
Date: Fri, 30 Jan 2026 18:29:41 +0000
Message-ID: <484013.c3825081324@nixpkgs.nixlore.dev>
In-Reply-To: <484013@nixpkgs.nixlore.dev>
References: <484013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484013#issuecomment-3825081324
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have managed to create a setup that reproduces this on my laptop:
```sh
#!/usr/bin/env bash

SUDO="sudo"
# If 1 does not work to reproduce the problem, try setting it to 10 or a number in between.
DELAY="1"

img="$(mktemp)"
echo "Creating image on $img"

# Create 1GB img file
dd if=/dev/zero of="$img" bs=1M count=1000
device="$($SUDO losetup --show --find "$img")"
echo "Mounted to $device"

$SUDO mkfs.ext4 "$device"

blocksize="$($SUDO blockdev --getsize "$device")"
echo "Blocksize: $blocksize"

echo "Creating /dev/mapper/dm-slow..."
echo "0 $blocksize delay $device 0 $DELAY" | $SUDO dmsetup create dm-slow

storeDir="$(mktemp -d)"
mntDir="$storeDir/nix/var/nix/builds"

mkdir -p "$mntDir"
$SUDO mount -o dirsync /dev/mapper/dm-slow "$mntDir"
$SUDO chown "$USER" "$mntDir"
echo "Mounted /dev/mapper/dm-slow at $mntDir"

echo
echo
echo "You can now run:"
echo "nix build --store $storeDir <installables>"

echo
echo
echo "To undo device setup, run the following command:"
echo "$SUDO umount $mntDir ; $SUDO dmsetup remove dm-slow ; $SUDO losetup -d $device ; rmdir $storeDir ; rm $img"
```
(courtesy of https://serverfault.com/questions/523509/linux-how-to-simulate-hard-disk-latency-i-want-to-increase-iowait-value-withou)

It uses `dm-mapper` to create an artificial delay of writes/reads, and, more importantly, mounts with `-o dirsync` to delay calls to `mkdir`.

Make sure to **run it without root**, unless you are running nix with root as well.

There are more detailed instructions in the upstream issue: https://github.com/pnpm/pnpm/issues/10535

Let me know if this works for you as well.
