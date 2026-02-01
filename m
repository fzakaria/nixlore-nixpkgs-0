From: "cowpride" <cowpride@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SoftEther: Services cannot start
Date: Sun, 01 Feb 2026 12:37:31 +0000
Message-ID: <485922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485922
X-GitHub-Login: cowpride
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

On NixOS the services don't start because they are run in a read only filesystem

### Steps to reproduce

In NixOS:

1. set up the service you are interested (e.g., VPN Server):
```
  services.softether = {
    enable = true;
    vpnserver.enable = true;
  };
```
2. Enable the new configuration (with `nixos-rebuild switch`)
3. Observe the Service fail
```
$ sudo systemctl status vpnserver.service 
○ vpnserver.service - SoftEther VPN Server
     Loaded: loaded (/etc/systemd/system/vpnserver.service; enabled; preset: ignored)
     Active: inactive (dead)

Feb 01 00:09:05 router vpnserver[46560]: Unable to create /nix/store/<hash>-softether-4.44-9807-rtm/var/lib/softether/vpnserver/.VPN-<MAC>.
Feb 01 00:09:05 router systemd[1]: vpnserver.service: Deactivated successfully.
Feb 01 00:09:05 router systemd[1]: Started SoftEther VPN Server.
Feb 01 00:21:57 router systemd[1]: Starting SoftEther VPN Server...
Feb 01 00:21:57 router vpnserver[61412]: -- Alert: SoftEther VPN Kernel --
Feb 01 00:21:57 router vpnserver[61412]: Unable to create /nix/store/<hash>-softether-4.44-9807-rtm/var/lib/softether/vpnserver/.VPN-<MAC>.
Feb 01 00:21:57 router vpnserver[61416]: -- Alert: SoftEther VPN Kernel --
Feb 01 00:21:57 router vpnserver[61416]: Unable to create /nix/store/<hash>-softether-4.44-9807-rtm/var/lib/softether/vpnserver/.VPN-<MAC>.
Feb 01 00:21:57 router systemd[1]: vpnserver.service: Deactivated successfully.
Feb 01 00:21:57 router systemd[1]: Started SoftEther VPN Server.

```
### Expected behaviour

The service is up, not failing :)

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.67, NixOS, 25.11 (Xantusia), 25.11.4882.fa83fd837f30`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - channels(marco): `""`
 - nixpkgs: `/nix/store/<hash>-nixos-25.11/nixos`

### Notify maintainers

@rick68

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
GitHub: https://github.com/NixOS/nixpkgs/issues/485922
