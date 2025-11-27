From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/proxmox-image: add cloudImage build output
Date: Thu, 27 Nov 2025 04:51:00 +0000
Message-ID: <429178.c3584195455@nixpkgs.nixlore.dev>
In-Reply-To: <429178@nixpkgs.nixlore.dev>
References: <429178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429178#issuecomment-3584195455
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[illustris@desktop:~/src/nixpkgs]$ nix-shell -p nixpkgs-review --run "nixpkgs-review pr 429178"
No GitHub token provided via GITHUB_TOKEN variable. Falling back to local evaluation.
Tip: Install the `gh` command line tool and run `gh auth login` to authenticate.
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/429178/merge:refs/nixpkgs-review/1
remote: Enumerating objects: 54, done.
remote: Counting objects: 100% (35/35), done.
remote: Compressing objects: 100% (17/17), done.
remote: Total 54 (delta 25), reused 18 (delta 18), pack-reused 19 (from 3)
Unpacking objects: 100% (54/54), 289.41 KiB | 6.03 MiB/s, done.
From https://github.com/NixOS/nixpkgs
   de77917f8a75..5f53aaf70369  master                 -> refs/nixpkgs-review/0
 + 2d4b6fc3df6e...33f293a9eee3 refs/pull/429178/merge -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/illustris/.cache/nixpkgs-review/pr-429178-3/nixpkgs 5f53aaf70369decb63c9bc4804341d94a6ff2865
Preparing worktree (detached HEAD 5f53aaf70369)
Updating files: 100% (50071/50071), done.
HEAD is now at 5f53aaf70369 bookstack: 25.11.2 -> 25.11.4 (#465454)
Local evaluation for computing rebuilds
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/illustris/.cache/nixpkgs-review/pr-429178-3/nixpkgs nixpkgs-overlays=/tmp/nix-shell-448960-0/tmps0kp57lh -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff 33f293a9eee3f0cfcac0dfe7b7e72468e53ede30
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/illustris/.cache/nixpkgs-review/pr-429178-3/nixpkgs nixpkgs-overlays=/tmp/nix-shell-448960-0/tmps0kp57lh -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
--------- Impacted packages on 'x86_64-linux' ---------
2 packages updated:
nixos-install-tools nixos-system-nixos-test


Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/429178
--------- Report for 'x86_64-linux' ---------
2 packages blacklisted:
nixos-install-tools tests.nixos-functions.nixos-test

Logs can be found under:
/home/illustris/.cache/nixpkgs-review/pr-429178-3/logs


$ /nix/store/xhpxj9p5r2prf3y4gxvf3z0gqf3h2mk4-nix-2.28.4/bin/nix-shell --argstr local-system x86_64-linux --argstr nixpkgs-path /home/illustris/.cache/nixpkgs-review/pr-429178-3/nixpkgs --argstr nixpkgs-config-path /tmp/nix-shell-448960-0/tmpxzmgqdir.nix --argstr attrs-path /home/illustris/.cache/nixpkgs-review/pr-429178-3/attrs.nix --nix-path 'nixpkgs=/home/illustris/.cache/nixpkgs-review/pr-429178-3/nixpkgs nixpkgs-overlays=/tmp/nix-shell-448960-0/tmps0kp57lh' /nix/store/bngr2fmvjxcpqxfx281qlr1wlv7684sf-nixpkgs-review-3.4.0/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-429178-3]$ nix-build ./nixpkgs/nixos/release.nix -A proxmoxCloudImage
evaluation warning: system.stateVersion is not set, defaulting to 26.05. Read why this matters on https://nixos.org/manual/nixos/stable/options.html#opt-system.stateVersion.
these 20 derivations will be built:
  /nix/store/3j1lsy1naqh026an1wq4ig6bvvnscxff-nixos-generate-config.drv
  ...
  /nix/store/ywbjxj21kplbanmzbd0m71i6birx6v9j-vzdump-qemu-nixos-26.05pre-git.drv
  
  ...
  
  copying path '/nix/store/z61zf33j0lri6izd6yv1l7cvvzj0rykl-nixos-system-unnamed-26.05pre-git' to 'local'...
installation finished!
Automatic disk size...
  Closure space use: 2705498112 bytes
  fudge: 140685901 bytes
  Filesystem size needed: 2846187520 bytes
  Additional space: 537919488 bytes
  Disk image size: 3384803328 bytes
Model:  (file)
Disk /build/nixos.raw: 3385MB
Sector size (logical/physical): 512B/512B
Partition Table: msdos
Disk Flags:

Number  Start   End     Size    Type     File system  Flags
 1      1049kB  3385MB  3384MB  primary  ext4

mke2fs 1.47.3 (8-Jul-2025)
Discarding device blocks: done
Creating filesystem with 826112 4k blocks and 206752 inodes
Filesystem UUID: e5574e88-ca82-40a2-840e-24ea913d942f
Superblock backups stored on blocks:
        32768, 98304, 163840, 229376, 294912, 819200

Allocating group tables: done
Writing inode tables: done
Creating journal (16384 blocks): done
Writing superblocks and filesystem accounting information: done

copying staging root to image...
[    0.000000] Linux version 6.6.0 (nixbld@localhost) (gcc (GCC) 14.3.0, GNU ld (GNU Binutils) 2.44) #1 Thu Nov 20 00:52:31 UTC 2025
[    0.000000] memblock address range: 0x7fffe9c00000 - 0x7ffff0000000
...
[   35.271953] reboot: Restarting system
[2025-11-27T04:24:54Z INFO  virtiofsd] Waiting for vhost-user socket connection...
[2025-11-27T04:24:54Z INFO  virtiofsd] Waiting for vhost-user socket connection...
[2025-11-27T04:24:55Z INFO  virtiofsd] Client connected, servicing requests
[2025-11-27T04:24:55Z INFO  virtiofsd] Client connected, servicing requests
WARNING: Image format was not specified for 'nixos.raw' and probing guessed raw.
         Automatically detecting the format is dangerous for raw images, write operations on block 0 will be restricted.
         Specify the 'raw' format explicitly to remove the restrictions.
cSeaBIOS (version rel-1.17.0-0-gb52ca86e094d-prebuilt.qemu.org)


iPXE (http://ipxe.org) 00:03.0 CA00 PCI2.10 PnP PMM+3EFD1B20+3EF31B20 CA00



Booting from ROM...
Probing EDD (edd=off to disable)... ocloading kernel modules...
mounting Nix store...
mounting host's temporary directory...
starting stage 2 (/nix/store/rl6hkw0fss2mws5zbvbjmwzfn3d5vn5j-vm-run-stage2)
tune2fs 1.47.3 (8-Jul-2025)
Setting maximal mount count to -1
Setting interval between checks to 0 seconds
Setting time filesystem last checked to Thu Nov 27 04:24:56 2025

setting up /etc...
updating GRUB 2 menu...
installing the GRUB 2 boot loader on /dev/vda...
Installing for i386-pc platform.
Installation finished. No error reported.
tune2fs 1.47.3 (8-Jul-2025)
Setting maximal mount count to -1
Setting interval between checks to 0 seconds
Setting time filesystem last checked to Thu Nov 27 04:24:59 2025

tune2fs 1.47.3 (8-Jul-2025)
Setting time filesystem last checked to Thu Jan  1 00:00:00 1970

[    3.763355] reboot: Power down
[2025-11-27T04:24:59Z INFO  virtiofsd] Client disconnected, shutting down
[2025-11-27T04:24:59Z INFO  virtiofsd] Client disconnected, shutting down
/nix/store/diamk2qnsnq5mba03prmr0lqiw3dh0dg-vzdump-qemu-nixos-26.05pre-git
  ```
  ```
  [nix-shell:~/.cache/nixpkgs-review/pr-429178-3]$ scp result/vzdump-qemu-nixos-26.05pre-git.img root@192.168.128.25:~/
vzdump-qemu-nixos-26.05pre-git.img
[nix-shell:~/.cache/nixpkgs-review/pr-429178-3]$ ssh root@192.168.128.25
root@wonderland:~# qm create 8000 --memory 2048 --net0 virtio,bridge=vmbr0 --scsihw virtio-scsi-single
root@wonderland:~# qm set 8000 --virtio0 local-lvm:0,import-from=$PWD/vzdump-qemu-nixos-26.05pre-git.img
update VM 8000: -virtio0 local-lvm:0,import-from=/root/vzdump-qemu-nixos-26.05pre-git.img
  Logical volume "vm-8000-disk-0" created.
transferred 0.0 B of 3.2 GiB (0.00%)
...
transferred 3.2 GiB of 3.2 GiB (100.00%)
virtio0: successfully created disk 'local-lvm:vm-8000-disk-0,size=3228M'
root@wonderland:~# qm set 8000 --ide2 local-lvm:cloudinit
update VM 8000: -ide2 local-lvm:cloudinit
  Logical volume "vm-8000-cloudinit" created.
ide2: successfully created disk 'local-lvm:vm-8000-cloudinit,media=cdrom'
generating cloud-init ISO
root@wonderland:~# qm set 8000 --boot order=virtio0
update VM 8000: -boot order=virtio0
root@wonderland:~# qm set 8000 --serial0 socket --vga serial0
update VM 8000: -serial0 socket -vga serial0
root@wonderland:~# qm set 8000 --agent 1
update VM 8000: -agent 1
root@wonderland:~# qm set 8000 --ipconfig0 ip=192.168.1.123/24,gw=192.168.1.1
update VM 8000: -ipconfig0 ip=192.168.1.123/24,gw=192.168.1.1
root@wonderland:~# qm set 8000 --name nixos-cloud-image-test
update VM 8000: -name nixos-cloud-image-test
root@wonderland:~# qm set 8000 --ostype l26
update VM 8000: -ostype l26

root@wonderland:~# qm start 8000 && qm terminal 8000
generating cloud-init ISO
starting serial terminal on interface serial0 (press Ctrl+O to exit)
Booting from Hard Disk...
GRUB loading.
Welcome to GRUB!
...
<<< Welcome to NixOS 26.05pre-git (x86_64) - ttyS0 >>>

Run 'nixos-help' for the NixOS manual.

nixos-cloud-image-test login:
```
```
root@wonderland:~# qm guest exec 8000 -- /bin/sh -lc hostname
{
   "exitcode" : 0,
   "exited" : 1,
   "out-data" : "nixos-cloud-image-test\n",
   "out-truncated" : 0
}
```
