From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: v11.7.0 -> v12.1.0
Date: Thu, 05 Mar 2026 05:29:46 +0000
Message-ID: <496509.c4002323318@nixpkgs.nixlore.dev>
In-Reply-To: <496509@nixpkgs.nixlore.dev>
References: <496509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496509#issuecomment-4002323318
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xanderio @phip1611 @hertrste 

"Unable to locate executable '/usr/bin/sh': No such file or directory"

Me too =)

```
❯ sudo nixos-rebuild --keep-going --keep-failed switch --flake .
warning: Git tree '/home/spiage/repos/spiage/nixos-config' is dirty
building the system configuration...
warning: Git tree '/home/spiage/repos/spiage/nixos-config' is dirty
Checking switch inhibitors... done
stopping the following units: accounts-daemon.service, systemd-modules-load.service, systemd-tmpfiles-resetup.service
activating the configuration...
setting up /etc...
reloading user units for spiage...
restarting sysinit-reactivation.target
reloading the following units: dbus.service
restarting the following units: polkit.service
starting the following units: accounts-daemon.service, systemd-modules-load.service, systemd-tmpfiles-resetup.service
the following new units were started: libvirt-guests.service, libvirtd-admin.socket, libvirtd-ro.socket, libvirtd.socket, virt-guest-shutdown.target, virtlockd.socket, virtlogd.socket
warning: the following units failed: virt-secret-init-encryption.service
× virt-secret-init-encryption.service
     Loaded: loaded (/etc/systemd/system/virt-secret-init-encryption.service; linked; preset: ignored)
     Active: failed (Result: exit-code) since Thu 2026-03-05 01:25:39 MSK; 336ms ago
 Invocation: fb95d5ef79de4d0eb853273a7e7163c2
    Process: 82662 ExecStart=/usr/bin/sh -c umask 0077 && (dd if=/dev/random status=none bs=32 count=1 | systemd-creds encrypt --name=secrets-encryption-key - /var/lib/libvirt/secrets/secrets-encryption-key) (code=exited, status=203/EXEC)
   Main PID: 82662 (code=exited, status=203/EXEC)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
   Mem peak: 2M
        CPU: 2ms

мар 05 01:25:39 a7 systemd[1]: Starting virt-secret-init-encryption.service...
мар 05 01:25:39 a7 (sh)[82662]: virt-secret-init-encryption.service: Unable to locate executable '/usr/bin/sh': No such file or directory
мар 05 01:25:39 a7 (sh)[82662]: virt-secret-init-encryption.service: Failed at step EXEC spawning /usr/bin/sh: No such file or directory
мар 05 01:25:39 a7 systemd[1]: virt-secret-init-encryption.service: Main process exited, code=exited, status=203/EXEC
мар 05 01:25:39 a7 systemd[1]: virt-secret-init-encryption.service: Failed with result 'exit-code'.
мар 05 01:25:39 a7 systemd[1]: Failed to start virt-secret-init-encryption.service.
Command 'systemd-run -E LOCALE_ARCHIVE -E NIXOS_INSTALL_BOOTLOADER -E NIXOS_NO_CHECK --collect --no-ask-password --pipe --quiet --service-type=exec --unit=nixos-rebuild-switch-to-configuration /nix/store/in5hd63nc4j2cd7z56mx30hsh1cjpy98-nixos-system-a7-26.05.20260304.3283838/bin/switch-to-configuration switch' returned non-zero exit status 4.
```
