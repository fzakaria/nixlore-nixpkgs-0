From: "BlastboomStrice" <BlastboomStrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/clamav: clamdscan.service: Main process exited, code=exited, status=2/INVALIDARGUMENT when scanning Not supported file type
Date: Sat, 05 Sep 2026 10:11:09 +0000
Message-ID: <560149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560149
X-GitHub-Login: BlastboomStrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Through the module I can set up clamdscan to scan some specified directories.
When it tries to scan an unsupported file (I think in my case the unix sockets in `/tmp`), it exits with non-zero exit code, specifically exit code `2`.
This makes systemd think the service failed, while simply the service encountered some files it did not know how to scan.

Is there a way to change this behavior as I suspect it may cause other stuff to fail (especially if you hook other services on `clamdscan.service`) or should this be the intended behavior? If the latter applies, you can close this issue as not planned.

### Steps to reproduce

1. Add this code to the `configuration.nix` file:
     ```nix
    # CLAMAV-SETUP-BEGIN
    services.clamav = {
      clamonacc.enable = true;
      daemon.enable = true;
      fangfrisch.enable = true;
      scanner = {
        enable = true;
        scanDirectories = [ "/tmp" ];
        interval = "2026-09-05 12:59:00 EEST";
      };
      updater.enable = true;
    };
    # CLAMAV-SETUP-END
    ```
2. Rebuild the systemd.
3. Wait for the timer to trigger the scan.
4. Check the logs of the service with `$ journalctl -u clamdscan.service`
5. See that the service failed to start.

### Expected behaviour

In step 5. I'd expect to see that the scan completed successfully and the services started successfully.

### Screenshots

_No response_

### Relevant log output

```console
$ journalctl -u clamdscan.service
-- Boot 38d97a5c07fc4a13b7faa3ac7096e9c0 --
Σεπ 05 12:59:02 nixos-base systemd[1]: Starting ClamAV virus scanner...
Σεπ 05 12:59:02 nixos-base clamdscan[29250]: WARNING: /tmp/plasmalogin-auth-003f5a44-b7b7-438a-9ba7-f53aed78bc6a: Not supported file type
Σεπ 05 12:59:02 nixos-base clamdscan[29250]: WARNING: /tmp/systemd-private-38d97a5c07fc4a13b7faa3ac7096e9c0-vboxnet0.service-GHfKun/tmp/.vbox-root-ipc/ipcd: Not suppo>
Σεπ 05 12:59:02 nixos-base clamdscan[29250]: WARNING: /tmp/.X11-unix/X0: Not supported file type
Σεπ 05 12:59:02 nixos-base clamdscan[29250]: WARNING: /tmp/.ICE-unix/3058: Not supported file type
Σεπ 05 12:59:02 nixos-base clamdscan[29250]: ----------- SCAN SUMMARY -----------
Σεπ 05 12:59:02 nixos-base clamdscan[29250]: Infected files: 0
Σεπ 05 12:59:02 nixos-base clamdscan[29250]: Total errors: 4
Σεπ 05 12:59:02 nixos-base clamdscan[29250]: Time: 0.002 sec (0 m 0 s)
Σεπ 05 12:59:02 nixos-base clamdscan[29250]: Start Date: 2026:09:05 12:59:02
Σεπ 05 12:59:02 nixos-base clamdscan[29250]: End Date:   2026:09:05 12:59:02
Σεπ 05 12:59:02 nixos-base systemd[1]: clamdscan.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
Σεπ 05 12:59:02 nixos-base systemd[1]: clamdscan.service: Failed with result 'exit-code'.
Σεπ 05 12:59:02 nixos-base systemd[1]: Failed to start ClamAV virus scanner.
```

### Additional context

I think from reading the module in https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/security/clamav.nix that the clamdscan service runs as root.
The unsupported files need root access to list them:

```console
$ sudo ls -l /tmp/plasmalogin-auth-003f5a44-b7b7-438a-9ba7-f53aed78bc6a /tmp/systemd-private-38d97a5c07fc4a13b7faa3ac7096e9c0-vboxnet0.service-GHfKun/tmp/.vbox-root-ipc/ipcd /tmp/.X11-unix/X0 /tmp/.ICE-unix/3058
srwxrwxrwx 1 base users 0 Σεπ   5 12:33 /tmp/.ICE-unix/3058
srwxr-xr-x 1 root root  0 Σεπ   5 12:32 /tmp/plasmalogin-auth-003f5a44-b7b7-438a-9ba7-f53aed78bc6a
srwxr-xr-x 1 root root  0 Σεπ   5 12:32 /tmp/systemd-private-38d97a5c07fc4a13b7faa3ac7096e9c0-vboxnet0.service-GHfKun/tmp/.vbox-root-ipc/ipcd
srwxr-xr-x 1 base users 0 Σεπ   5 12:32 /tmp/.X11-unix/X0
```

To test that it is not a permission issue (also it would mention it anyways), I run the clamdscan command manually in various ways (tried to adhere to the command inside the module in the first 2 tests):
```console
$ sudo clamdscan --multiscan --fdpass --infected --allmatch "/tmp" 
WARNING: /tmp/plasmalogin-auth-003f5a44-b7b7-438a-9ba7-f53aed78bc6a: Not supported file type
WARNING: /tmp/systemd-private-38d97a5c07fc4a13b7faa3ac7096e9c0-vboxnet0.service-GHfKun/tmp/.vbox-root-ipc/ipcd: Not supported file type
WARNING: /tmp/.X11-unix/X0: Not supported file type
WARNING: /tmp/.ICE-unix/3058: Not supported file type

----------- SCAN SUMMARY -----------
Infected files: 0
Total errors: 4
Time: 0.007 sec (0 m 0 s)
Start Date: 2026:09:05 13:05:41
End Date:   2026:09:05 13:05:41

$ sudo clamdscan --multiscan --fdpass --infected --allmatch "/tmp" &> /dev/null ; echo $?
2

$ sudo clamdscan --multiscan --fdpass --infected --allmatch --verbose "/tmp"
WARNING: /tmp/plasmalogin-auth-003f5a44-b7b7-438a-9ba7-f53aed78bc6a: Not supported file type
WARNING: /tmp/systemd-private-38d97a5c07fc4a13b7faa3ac7096e9c0-vboxnet0.service-GHfKun/tmp/.vbox-root-ipc/ipcd: Not supported file type
WARNING: /tmp/.X11-unix/X0: Not supported file type
WARNING: /tmp/.ICE-unix/3058: Not supported file type

----------- SCAN SUMMARY -----------
Infected files: 0
Total errors: 4
Time: 0.006 sec (0 m 0 s)
Start Date: 2026:09:05 13:03:05
End Date:   2026:09:05 13:03:05

$ sudo clamdscan --multiscan --fdpass --infected --allmatch --verbose "/tmp" &> /dev/null ; echo $?
2

$ sudo clamdscan --multiscan --fdpass --infected --allmatch --verbose "/tmp"
WARNING: /tmp/plasmalogin-auth-003f5a44-b7b7-438a-9ba7-f53aed78bc6a: Not supported file type
WARNING: /tmp/systemd-private-38d97a5c07fc4a13b7faa3ac7096e9c0-vboxnet0.service-GHfKun/tmp/.vbox-root-ipc/ipcd: Not supported file type
WARNING: /tmp/.X11-unix/X0: Not supported file type
WARNING: /tmp/.ICE-unix/3058: Not supported file type

----------- SCAN SUMMARY -----------
Infected files: 0
Total errors: 4
Time: 0.006 sec (0 m 0 s)
Start Date: 2026:09:05 13:03:05
End Date:   2026:09:05 13:03:05

$ sudo clamdscan --multiscan --fdpass --infected --allmatch --quiet "/tmp" 

$ run0 clamdscan --multiscan --fdpass --infected --allmatch --verbose "/tmp"
==== AUTHENTICATING FOR org.freedesktop.systemd1.manage-units ====
Authentication is required to start transient unit 'run-p31152-i31153.service'.
Authenticating as: base
Password: 
==== AUTHENTICATION COMPLETE ====
WARNING: /tmp/plasmalogin-auth-003f5a44-b7b7-438a-9ba7-f53aed78bc6a: Not supported file type
WARNING: /tmp/systemd-private-38d97a5c07fc4a13b7faa3ac7096e9c0-vboxnet0.service-GHfKun/tmp/.vbox-root-ipc/ipcd: Not supported file type
WARNING: /tmp/.X11-unix/X0: Not supported file type
WARNING: /tmp/.ICE-unix/3058: Not supported file type

----------- SCAN SUMMARY -----------
Infected files: 0
Total errors: 4
Time: 0.006 sec (0 m 0 s)
Start Date: 2026:09:05 13:03:16
End Date:   2026:09:05 13:03:16
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.48, NixOS, 26.11 (Zokor), 26.11.20260904.801bef6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/base/.config/nix/nix.conf:/home/base/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/base/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/base/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/base/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/base/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/8sg28drxkav5yl3na1w98xz4g238vysa-lix-2.95.2/share`
 - nixpkgs: `/nix/store/dgl0m61l12l94psyr98mlyz7r48mkjnx-source`

### Notify maintainers

This module has no maintainers:/

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/560149
