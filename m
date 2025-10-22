From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.virtualboxGuestAdditions: Add depmod config
Date: Wed, 22 Oct 2025 09:03:09 +0000
Message-ID: <451212.c3431226526@nixpkgs.nixlore.dev>
In-Reply-To: <451212@nixpkgs.nixlore.dev>
References: <451212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451212#issuecomment-3431226526
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tested that modules are still loaded and working.

Adding some more information. I've tested with NixOS 25.05 and #421925 applied to see if the overrides work. You can see that the 3rdparty modules are used.

Mainline / in-tree modules
```
[root@devsystem:~]# zgrep "VBOX" /proc/config.gz 
CONFIG_DRM_VBOXVIDEO=m
CONFIG_VBOXGUEST=m
CONFIG_VBOXSF_FS=m

[root@devsystem:~]# find /nix/store/h489plv0lmawhhm693008h10y5a6a2vk-linux-6.12.53/ -name '*vbox*.ko*'
/nix/store/h489plv0lmawhhm693008h10y5a6a2vk-linux-6.12.53/lib/modules/6.12.53/kernel/drivers/gpu/drm/vboxvideo/vboxvideo.ko.xz
/nix/store/h489plv0lmawhhm693008h10y5a6a2vk-linux-6.12.53/lib/modules/6.12.53/kernel/drivers/virt/vboxguest/vboxguest.ko.xz
/nix/store/h489plv0lmawhhm693008h10y5a6a2vk-linux-6.12.53/lib/modules/6.12.53/kernel/fs/vboxsf/vboxsf.ko.xz

[root@devsystem:~]# modinfo /nix/store/h489plv0lmawhhm693008h10y5a6a2vk-linux-6.12.53/lib/modules/6.12.53/kernel/drivers/gpu/drm/vboxvideo/vboxvideo.ko.xz
filename:       /nix/store/h489plv0lmawhhm693008h10y5a6a2vk-linux-6.12.53/lib/modules/6.12.53/kernel/drivers/gpu/drm/vboxvideo/vboxvideo.ko.xz
license:        GPL and additional rights
description:    Oracle VM VirtualBox Graphics Card
author:         Hans de Goede <hdegoede@redhat.com>
author:         Oracle Corporation
alias:          pci:v000080EEd0000BEEFsv*sd*bc*sc*i*
depends:        drm_vram_helper,drm_ttm_helper
intree:         Y
name:           vboxvideo
retpoline:      Y
vermagic:       6.12.53 SMP preempt mod_unload 
parm:           modeset:Disable/Enable modesetting (int)

[root@devsystem:~]# modinfo /nix/store/h489plv0lmawhhm693008h10y5a6a2vk-linux-6.12.53/lib/modules/6.12.53/kernel/drivers/virt/vboxguest/vboxguest.ko.xz
filename:       /nix/store/h489plv0lmawhhm693008h10y5a6a2vk-linux-6.12.53/lib/modules/6.12.53/kernel/drivers/virt/vboxguest/vboxguest.ko.xz
license:        GPL
description:    Oracle VM VirtualBox Guest Additions for Linux Module
author:         Oracle Corporation
alias:          pci:v000080EEd0000CAFEsv00000000sd00000000bc*sc*i*
depends:        
intree:         Y
name:           vboxguest
retpoline:      Y
vermagic:       6.12.53 SMP preempt mod_unload 

[root@devsystem:~]# modinfo /nix/store/h489plv0lmawhhm693008h10y5a6a2vk-linux-6.12.53/lib/modules/6.12.53/kernel/fs/vboxsf/vboxsf.ko.xz
filename:       /nix/store/h489plv0lmawhhm693008h10y5a6a2vk-linux-6.12.53/lib/modules/6.12.53/kernel/fs/vboxsf/vboxsf.ko.xz
alias:          fs-vboxsf
license:        GPL v2
author:         Oracle Corporation
description:    Oracle VM VirtualBox Module for Host File System Access
depends:        vboxguest
intree:         Y
name:           vboxsf
retpoline:      Y
vermagic:       6.12.53 SMP preempt mod_unload 
parm:           follow_symlinks:Let host resolve symlinks rather than showing them (int)
```
3rdparty / out-of-tree modules
```
[root@devsystem:~]# modinfo vboxsf
filename:       /run/booted-system/kernel-modules/lib/modules/6.12.53/misc/vboxsf.ko.xz
version:        7.1.12_NixOS r169651
alias:          fs-vboxsf
license:        GPL and additional rights
author:         Oracle and/or its affiliates
description:    Oracle VirtualBox VFS Module for Host File System Access
srcversion:     3F36334DC23C9685FE673B6
depends:        vboxguest
name:           vboxsf
retpoline:      Y
vermagic:       6.12.53 SMP preempt mod_unload 
parm:           disabled:Disable automatic module loading (int)
parm:           follow_symlinks:Let host resolve symlinks rather than showing them (int)

[root@devsystem:~]# modinfo vboxvideo
filename:       /run/booted-system/kernel-modules/lib/modules/6.12.53/misc/vboxvideo.ko.xz
version:        7.1.12_NixOS r169651
license:        GPL and additional rights
description:    Oracle VirtualBox Graphics Card
author:         Oracle and/or its affiliates
srcversion:     00634ABEA6AA4C1563CD58B
alias:          pci:v000080EEd0000BEEFsv*sd*bc*sc*i*
depends:        ttm,drm_ttm_helper
name:           vboxvideo
retpoline:      Y
vermagic:       6.12.53 SMP preempt mod_unload 
parm:           disabled:Disable automatic module loading (int)
parm:           modeset:Disable/Enable modesetting (int)

[root@devsystem:~]# modinfo vboxguest
filename:       /run/booted-system/kernel-modules/lib/modules/6.12.53/misc/vboxguest.ko.xz
version:        7.1.12_NixOS r169651
license:        GPL
description:    Oracle VirtualBox Guest Additions for Linux Module
author:         Oracle and/or its affiliates
srcversion:     FE5030ADABFE3976953C82A
alias:          pci:v000080EEd0000CAFEsv00000000sd00000000bc*sc*i*
depends:        
name:           vboxguest
retpoline:      Y
vermagic:       6.12.53 SMP preempt mod_unload 
parm:           disabled:Disable automatic module loading (int)
```
