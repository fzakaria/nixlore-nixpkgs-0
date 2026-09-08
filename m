From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/incus/virtual-machine: switch to repart image for more customization
Date: Tue, 08 Sep 2026 20:12:35 +0000
Message-ID: <560600.c5591238850@nixpkgs.nixlore.dev>
In-Reply-To: <560600@nixpkgs.nixlore.dev>
References: <560600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560600#issuecomment-5591238850
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just build myself an x86-64 image:

```
[root@nixos_x86-64_after:~]# df -h / /boot/
Filesystem      Size  Used Avail Use% Mounted on
/dev/sda2       9.2G  1.5G  7.7G  17% /
/dev/sda1       511M   42M  470M   9% /boot

[root@nixos_x86-64_after:~]# df -i / /boot/
Filesystem      Inodes  IUsed   IFree IUse% Mounted on
/dev/sda2      1230592 132698 1097894   11% /
/dev/sda1            0      0       0     - /boot
```

Without this change it looks like this:

```
[root@nixos_x86-64_before:~]# df -h / /boot/
Filesystem      Size  Used Avail Use% Mounted on
/dev/sda2       9.6G  2.0G  7.2G  22% /
/dev/sda1       249M   42M  207M  17% /boot

[root@nixos_x86-64_before:~]# df -i / /boot/
Filesystem     Inodes  IUsed  IFree IUse% Mounted on
/dev/sda2      625248 225131 400117   37% /
/dev/sda1           0      0      0     - /boot
```

So the reduced number of bytes per inode does indeed result in a more appropriate ratio of used inodes to used storage and it should be much less likely to run out of inodes.

I used the commands from [this PR](https://github.com/NixOS/nixpkgs/pull/517069) to build and import the image.

It seems like the change even reduced the storage consumption on the root partition so that's also nice.

I also verified that the image generation on aarch64-linux is successful but i only used a qemu-system-aarch64 command to start a VM from the qcow2 image (so not via incus, that's qhy the image isn't expanded):

```
[root@nixos_aarch64_after:~]# df -h / /boot/
Filesystem      Size  Used Avail Use% Mounted on
/dev/vda2       2.9G  1.7G  1.3G  56% /
/dev/vda1      1022M   88M  935M   9% /boot

[root@nixos_aarch64_after:~]# df -i / /boot/
Filesystem     Inodes  IUsed  IFree IUse% Mounted on
/dev/vda2      397200 133349 263851   34% /
/dev/vda1           0      0      0     - /
```

Without the Commits from this PR it looks like this:

```
[root@nixos_aarch64_before:~]# df -h / /boot/
Filesystem      Size  Used Avail Use% Mounted on
/dev/vda2       4.2G  2.2G  1.8G  56% /
/dev/vda1       249M   88M  162M  36% /boot

[root@nixos_aarch64_before:~]# df -i / /boot/
Filesystem     Inodes  IUsed IFree IUse% Mounted on
/dev/vda2      281680 227244 54436   81% /
/dev/vda1           0      0     0     - /
```

I guess this should get an Release Notes entry?

Otherwise this seems good to me.
