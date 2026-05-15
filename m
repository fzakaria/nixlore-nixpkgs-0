From: "SPFabGerman" <SPFabGerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nvidia: Runtime D3 power management not working
Date: Fri, 15 May 2026 10:32:42 +0000
Message-ID: <518773.c4459024781@nixpkgs.nixlore.dev>
In-Reply-To: <518773@nixpkgs.nixlore.dev>
References: <518773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518773#issuecomment-4459024781
X-GitHub-Login: SPFabGerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late reply, I was quite busy the last few days.

There does indeed seem to be some problem with udev:
```
Mai 15 12:24:12 fabians-nix-tuxedo systemd-udevd[290]: Using default interface naming scheme 'v260'.
Mai 15 12:24:12 fabians-nix-tuxedo systemd[1]: Started Rule-based Manager for Device Events and Files.
Mai 15 12:24:13 fabians-nix-tuxedo systemd[1]: Stopping Rule-based Manager for Device Events and Files...
Mai 15 12:24:13 fabians-nix-tuxedo systemd[1]: systemd-udevd.service: Deactivated successfully.
Mai 15 12:24:13 fabians-nix-tuxedo systemd[1]: Stopped Rule-based Manager for Device Events and Files.
Mai 15 12:24:13 fabians-nix-tuxedo systemd[1]: systemd-udevd.service: Consumed 1.176s CPU time over 1.510s wall clock time, 48M memory peak.
Mai 15 12:24:15 fabians-nix-tuxedo systemd[1]: Starting Rule-based Manager for Device Events and Files...
Mai 15 12:24:15 fabians-nix-tuxedo systemd-udevd[920]: Using default interface naming scheme 'v260'.
Mai 15 12:24:15 fabians-nix-tuxedo systemd[1]: Started Rule-based Manager for Device Events and Files.
Mai 15 12:24:17 fabians-nix-tuxedo (udev-worker)[938]: nvidia: Process '/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/bash -c 'mknod -m 666 /dev/nvidiactl c 195 255'' failed with exit code 1.
Mai 15 12:24:17 fabians-nix-tuxedo (udev-worker)[938]: nvidia: Process '/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/bash -c 'for i in $(cat /proc/driver/nvidia/gpus/*/information | grep Minor | cut -d \  -f 4); do mknod -m 666 /dev/nvidia${i} c 195 ${i}; done'' failed with exit code 1.
```

The error appears consistently at every boot. I again also checked with ArchLinux, where the error does not appear. So that definitely seems related.
However, I don't know enough about udev or the NVIDIA driver to tell what causes it.
