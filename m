From: "TheWolfStreet" <TheWolfStreet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libvirt: fix virt-secret-init-encryption shell path
Date: Fri, 06 Mar 2026 15:18:35 +0000
Message-ID: <497248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497248
X-GitHub-Login: TheWolfStreet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem
`virt-secret-init-encryption.service` in libvirt calls `/usr/bin/sh`, which does not exist on NixOS. This makes the unit fail with `status=203/EXEC` during `nixos-rebuild switch`.
## Fix
Use a store-path wrapper generated via `writeShellApplication` and replace `/usr/bin/sh` in both:
- `src/secret/virt-secret-init-encryption.service.in`
- the installed `virt-secret-init-encryption.service`
## Result
The unit runs on NixOS without depending on `/usr/bin/sh`.
## Repro
- Enable `virtualisation.libvirtd.enable = true;`
- Run `sudo nixos-rebuild switch`
- Observe failure before; success after
## System
- NixOS 26.05 (unstable)
- nixpkgs revision: `80bdc1e5ce51f56b19791b52b2901187931f5353`
- libvirt: 12.1.0

## Logs
```
Checking switch inhibitors... done
activating the configuration...
setting up /etc...
reloading user units for tws...
restarting sysinit-reactivation.target
the following new units were started: NetworkManager-dispatcher.service
warning: the following units failed: virt-secret-init-encryption.service
× virt-secret-init-encryption.service
     Loaded: loaded (/etc/systemd/system/virt-secret-init-encryption.service; linked; preset: ignored)
     Active: failed (Result: exit-code) since Fri 2026-03-06 16:53:44 IST; 997ms ago
 Invocation: e1d2bfdf6e5a4f3b9198a5e0baa988ef
    Process: 29319 ExecStart=/usr/bin/sh -c umask 0077 && (dd if=/dev/random status=none bs=32 count=1 | systemd-creds encrypt --name=secrets-encryption-key - /var/lib/libvirt/secrets/secrets-encryption-key) (code=exited, status=203/EXEC)
   Main PID: 29319 (code=exited, status=203/EXEC)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
   Mem peak: 2M
        CPU: 6ms

Mar 06 16:53:44 nixtop systemd[1]: Starting virt-secret-init-encryption.service...
Mar 06 16:53:44 nixtop (sh)[29319]: virt-secret-init-encryption.service: Unable to locate executable '/usr/bin/sh': No such file or directory
Mar 06 16:53:44 nixtop (sh)[29319]: virt-secret-init-encryption.service: Failed at step EXEC spawning /usr/bin/sh: No such file or directory
Mar 06 16:53:44 nixtop systemd[1]: virt-secret-init-encryption.service: Main process exited, code=exited, status=203/EXEC
Mar 06 16:53:44 nixtop systemd[1]: virt-secret-init-encryption.service: Failed with result 'exit-code'.
Mar 06 16:53:44 nixtop systemd[1]: Failed to start virt-secret-init-encryption.service.
Command 'systemd-run -E LOCALE_ARCHIVE -E NIXOS_INSTALL_BOOTLOADER -E NIXOS_NO_CHECK --collect --no-ask-password --pipe --quiet --service-type=exec --unit=nixos-rebuild-switch-to-configuration /nix/store/nj3vs3w4mx5w0jp4sfzrcb0qr26rzlq0-nixos-system-nixtop-26.05.20260304.80bdc1e/bin/switch-to-configuration switch' returned non-zero exit status 4.
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/497248
base-commit: 9f430b2e6f7606d6c9a98bccf09eae6ac90b1885
