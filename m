From: "ooonea" <ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: enable libudev support in userspace
Date: Wed, 11 Nov 2026 19:07:57 +0000
Message-ID: <578121.c6804844909@nixpkgs.nixlore.dev>
In-Reply-To: <578121@nixpkgs.nixlore.dev>
References: <578121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578121#issuecomment-6804844909
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the tested nixpkgs ZFS 2.4.4 build, creating a pool from a whole disk needs udev partition metadata. The reproducer is the minimal QEMU image-builder VM, which has devtmpfs but does not start udev. This does not mean every use of ZFS fails without udev.

With libudev enabled, the [whole-disk labelling path](https://github.com/openzfs/zfs/blob/zfs-2.4.4/lib/libzfs/os/linux/libzfs_pool_os.c#L333) writes the GPT and rescans the disk, then [waits for udev readiness and device links](https://github.com/openzfs/zfs/blob/zfs-2.4.4/lib/libzutil/os/linux/zutil_import_os.c#L582). The old no-libudev path only waited for the partition node to appear. Without the udev metadata, the enabled path waits about 30 seconds, then the reproduced command fails with ENODEV:

```
cannot label 'vdb': failed to detect device partitions on '/dev/vdb1': 19
Error preparing/labeling disk.
```

This stops pool creation and the image build. The GPT has already been written, so the failure can leave the target disk partitioned. This readiness check is in userspace provisioning, not the kernel I/O path of an already imported pool. My runtime reproduction covers pool creation; I have not qualified every administrative command in a udev-less environment.

There is also a released 2.4.4 detail: its readiness test checks the wrong feature macro and falls back to requiring DEVLINKS. OpenZFS already fixed that in [d72c4549](https://github.com/openzfs/zfs/commit/d72c4549082eea1745ed9ca7c3c4232fe38a8090) (#19213). That fix does not supply the missing daemon in this VM. For the stock package, #586737 starts udev with the stock storage rules inside this builder. The patched image build and a separate read-only import of its root VHD pass.

AI-assisted: OpenAI Codex.
