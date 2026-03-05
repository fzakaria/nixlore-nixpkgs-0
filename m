From: "Borgvall" <Borgvall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libvirt: virt-secret-init-encryption.service fails to start
Date: Thu, 05 Mar 2026 09:57:54 +0000
Message-ID: <496836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496836
X-GitHub-Login: Borgvall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Hi,

my autoupgrade on unstable failed today, because virt-secret-init-encryption.service fails to start. It seems to depend on `/usr/bin/sh`, which is not part of NixOS (see log output).

My full config can be found here: https://github.com/Borgvall/nixos.

### Steps to reproduce

1. Set option `virtualisation.libvirtd.enable = true;`
2. Upgrade to current unstable

### Expected behaviour

The service should start successfully.

### Screenshots

_No response_

### Relevant log output

```console
[johannes@johannes-pc:~]$ sudo nixos-rebuild --print-build-logs --update-input nixpkgs --no-write-lock-file switch
warning: '--update-input' is a deprecated alias for 'flake update' and will be removed in a future version.
warning: not writing modified lock file of flake 'git+file:///etc/nixos':
• Updated input 'nixpkgs':
    'github:NixOS/nixpkgs/0182a361324364ae3f436a63005877674cf45efb?narHash=sha256-0NBlEBKkN3lufyvFegY4TYv5mCNHbi5OmBDrzihbBMQ%3D' (2026-02-17)
  → 'github:NixOS/nixpkgs/80bdc1e5ce51f56b19791b52b2901187931f5353?narHash=sha256-QKyJ0QGWBn6r0invrMAK8dmJoBYWoOWy7lN%2BUHzW1jc%3D' (2026-03-04)
building the system configuration...
warning: '--update-input' is a deprecated alias for 'flake update' and will be removed in a future version.
warning: not writing modified lock file of flake 'git+file:///etc/nixos':
• Updated input 'nixpkgs':
    'github:NixOS/nixpkgs/0182a361324364ae3f436a63005877674cf45efb?narHash=sha256-0NBlEBKkN3lufyvFegY4TYv5mCNHbi5OmBDrzihbBMQ%3D' (2026-02-17)
  → 'github:NixOS/nixpkgs/80bdc1e5ce51f56b19791b52b2901187931f5353?narHash=sha256-QKyJ0QGWBn6r0invrMAK8dmJoBYWoOWy7lN%2BUHzW1jc%3D' (2026-03-04)
Checking switch inhibitors... done
activating the configuration...
setting up /etc...
reloading user units for johannes...
restarting sysinit-reactivation.target
the following new units were started: NetworkManager-dispatcher.service
warning: the following units failed: virt-secret-init-encryption.service
× virt-secret-init-encryption.service
     Loaded: loaded (/etc/systemd/system/virt-secret-init-encryption.service; linked; preset: ignored)
     Active: failed (Result: exit-code) since Thu 2026-03-05 09:56:09 CET; 385ms ago
 Invocation: 4ab37f009f6b44c5869408208a4c71a3
    Process: 9747 ExecStart=/usr/bin/sh -c umask 0077 && (dd if=/dev/random status=none bs=32 count=1 | systemd-creds encrypt --name=secrets-encryption-key - /var/lib/libvirt/secrets/secrets-encryption-key) (code=exited, status=203/EXEC)
   Main PID: 9747 (code=exited, status=203/EXEC)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
   Mem peak: 2M
        CPU: 5ms

Mär 05 09:56:09 johannes-pc systemd[1]: Starting virt-secret-init-encryption.service...
Mär 05 09:56:09 johannes-pc (sh)[9747]: virt-secret-init-encryption.service: Unable to locate executable '/usr/bin/sh': No such file or directory
Mär 05 09:56:09 johannes-pc (sh)[9747]: virt-secret-init-encryption.service: Failed at step EXEC spawning /usr/bin/sh: No such file or directory
Mär 05 09:56:09 johannes-pc systemd[1]: virt-secret-init-encryption.service: Main process exited, code=exited, status=203/EXEC
Mär 05 09:56:09 johannes-pc systemd[1]: virt-secret-init-encryption.service: Failed with result 'exit-code'.
Mär 05 09:56:09 johannes-pc systemd[1]: Failed to start virt-secret-init-encryption.service.
Command 'systemd-run -E LOCALE_ARCHIVE -E NIXOS_INSTALL_BOOTLOADER -E NIXOS_NO_CHECK --collect --no-ask-password --pipe --quiet --service-type=exec --unit=nixos-rebuild-switch-to-configuration /nix/store/hk5yb3x98h1rwkfv8vqmcx9m3rfpl7wy-nixos-system-johannes-pc-26.05.20260304.80bdc1e/bin/switch-to-configuration switch' returned non-zero exit status 4.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.5, NixOS, 26.05 (Yarara), 26.05.20260304.80bdc1e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/4cbg4rsanwlrgpgrw1926lxhy1723k70-source`

### Notify maintainers

@fpletz @globin @lovesegfault

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/496836
