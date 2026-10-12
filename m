From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/networking: Warnings about non-existing settings
Date: Mon, 12 Oct 2026 07:52:23 +0000
Message-ID: <573091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573091
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Every time I boot I get warnings like these:

```log
systemd-sysctl[614]: Couldn't write '0' to 'net/ipv4/conf/enp16s0/proxy_arp', ignoring: No such file or directory
systemd-sysctl[614]: Couldn't write '0' to 'net/ipv4/conf/wlp17s0/proxy_arp', ignoring: No such file or directory
systemd-sysctl[614]: Couldn't write '2' to 'net/ipv6/conf/enp16s0/use_tempaddr', ignoring: No such file or directory
systemd-sysctl[614]: Couldn't write '2' to 'net/ipv6/conf/wlp17s0/use_tempaddr', ignoring: No such file or directory
```

On another machine:

```log
systemd-sysctl[589]: Couldn't write '0' to 'net/ipv4/conf/wlo1/proxy_arp', ignoring: No such file or directory
systemd-sysctl[589]: Couldn't write '2' to 'net/ipv6/conf/wlo1/use_tempaddr', ignoring: No such file or directory
```

That is, "Couldn't write '[value]' to [NIC-specific location]".

### Steps to reproduce

Not sure, because I don't know when these started appearing. Maybe simply enabling networking?

### Expected behaviour

Ideally, the values should only be set if they are supported. If that is not possible to detect at build time, maybe there is a universally recognised "default" value for these features, and we can treat the relevant NixOS setting value as not needing an explicit configuration value. That is, if `proxy_arp = false`, can we avoid attempting to write anything to `net/[…]/proxy_arp`?

Ultimately, the goal would be no warnings at boot.

### Screenshots

_No response_

### Additional context

On a related note, I'd like to filter out these messages in the short term. `journalctl --boot --output=json | jq ". | select(.MESSAGE | match(\"Couldn't write '0' to 'net/ipv4/conf/wlp17s0/proxy_arp', ignoring: No such file or directory\"))"` says this was reported by "systemd-sysctl", but looking through the logs for that service I don't see the notifications:

```log
❯ journalctl --boot --output=cat --unit=systemd-sysctl
Starting Apply Kernel Variables...
Finished Apply Kernel Variables.
systemd-sysctl.service: Deactivated successfully.
Stopped Apply Kernel Variables.
Starting Apply Kernel Variables...
Finished Apply Kernel Variables.
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.55, NixOS, 26.11 (Zokor), 26.11.20261010.6510408`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/rhsxvv1380jmchb5p3a43d24mhlmp2ry-source`

### Notify maintainers

@rnhmjoj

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
GitHub: https://github.com/NixOS/nixpkgs/issues/573091
