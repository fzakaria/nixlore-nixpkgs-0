From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/all-hardware: Enable of_pmem/nd_pmem for U-Boot netinst
Date: Tue, 22 Sep 2026 16:19:06 +0000
Message-ID: <527458.c5780011777@nixpkgs.nixlore.dev>
In-Reply-To: <527458@nixpkgs.nixlore.dev>
References: <527458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527458#issuecomment-5780011777
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested this on native `loongarch64-linux` hardware.

With current `master`, neither `of_pmem` nor `nd_pmem` is included in the `hardware.enableAllHardware` initrd.
With this PR applied, both modules are included successfully:
```text
.../drivers/nvdimm/nd_pmem.ko.xz
.../drivers/nvdimm/of_pmem.ko.xz
```

The initrd built successfully with the `6.18.53` kernel, so the `hostPlatform.is64bit` condition works fine on loongarch64 too.

I haven't tested the full uboot/pmem boot path.
