From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iso-image: add support for `boot.loader.efi.installDeviceTree`
Date: Fri, 31 Oct 2025 16:54:20 +0000
Message-ID: <439700.c3473996199@nixpkgs.nixlore.dev>
In-Reply-To: <439700@nixpkgs.nixlore.dev>
References: <439700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439700#issuecomment-3473996199
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> generic-extlinux-compatible can specify both fdtfile or fdtdir. loadDeviceTree=true is equivalent to use fdtfile in extlinux.conf.

right but the default is to use fdtdir, so that should remain its default. Hence my whole point about letting each boot loader module set its own default for the option.

> Only rEFInd does not support loadDeviceTree (limine and grub to be implemented), loadDevcieTree just take no effect on rEFInd. We can warn user if they set boot.loader.refind.enable = true and boot.loader.loadDeviceTree = true.

I don't see why this is better than what I suggested. We can just have a clear indicator of whether the option is supported by a boot loader module and then error if it isn't supported. I don't see why we need to spaghettify the logic like that.
