From: "fractuscontext" <fractuscontext@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anylinuxfs: init at 0.21.1
Date: Tue, 24 Nov 2026 05:36:42 +0000
Message-ID: <591763.r6034225631@nixpkgs.nixlore.dev>
In-Reply-To: <591763@nixpkgs.nixlore.dev>
References: <591763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591763#pullrequestreview-6034225631
X-GitHub-Login: fractuscontext
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samirbgno 

Thanks for the review! I've decided to build the guest kernel is now built from source fork. There are no prebuilt binaries left, and binaryNativeCode is gone from sourceProvenance. It's ready to merge now.

The program is confirmed working 

```
~/Desktop/nixpkgs master ❯ ./result/bin/anylinuxfs shell -c 'modprobe zfs && lsmod | grep -E "^(zfs|spl)"; find /lib/modules -name "*.ko"; uname -a'

macOS: root_path: /Users/haruka/.anylinuxfs/alpine/rootfs
macOS: num_vcpus: 1
macOS: ram_size_mib: 512
zfs                  4079616  - 
spl                   114688  - 
/lib/modules/6.12.62/extra/zfs.ko
/lib/modules/6.12.62/extra/spl.ko
Linux localhost 6.12.62 #1-NixOS SMP @315532800 aarch64 Linux
```

```
~/Desktop/nixpkgs master ❯ ./result/bin/anylinuxfs shell --kernel-page-size 4k -c 'uname -a && getconf PAGESIZE'

macOS: root_path: /Users/haruka/.anylinuxfs/alpine/rootfs
macOS: num_vcpus: 1
macOS: ram_size_mib: 512
macOS: using 4K-page kernel
Linux localhost 6.12.62 #1-NixOS SMP @315532800 aarch64 Linux
4096
```
