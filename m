From: "joehealy" <joehealy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/bind: managed-keys state (RFC 5011) is lost on reboot
Date: Wed, 04 Nov 2026 23:19:04 +0000
Message-ID: <583374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583374
X-GitHub-Login: joehealy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

services.bind.directory defaults to /run/named, which is on tmpfs. BIND keeps state there that is meant to survive reboots, most importantly the managed-keys database used to follow DNSSEC trust anchor changes automatically (RFC 5011). It also keeps secondary zone copies and the journals for dynamic zones there. (I believe #204391 is related)

Because of this, a validating resolver’s ability to follow a root KSK rollover depends on the box never rebooting after the rollover. If it does reboot, BIND starts again from the keys compiled into bind.keys alone.

This caused an outage after the 11 October 2026 root KSK rollover, when KSK-2017 (20326) was replaced by KSK-2024 (38696):

The server was running BIND 9.18.16 (from a 23.05 machine which has since been upgraded), whose built-in bind.keys only has KSK-2017.
While it ran continuously, named had learned KSK-2024 through RFC 5011 and stored it in /run/named. Resolution kept working through the rollover.
After a power failure, /run/named was empty. BIND re-initialised from KSK-2017, which no longer signs the root DNSKEY RRset.
rndc managed-keys status showed keyid: 0, algorithm: 0, no trust for .. Every recursive lookup failed DNSSEC validation, while authoritative zones kept answering normally.

A current BIND includes KSK-2024 in bind.keys, so this exact failure won’t recur on up-to-date systems. But the same thing will happen at the next root KSK rollover to any server that reboots after it on an older package. Avoiding that dependency on software updates is the whole point of RFC 5011.




### Steps to reproduce

Enable services.bind with recursion and DNSSEC validation, using the default directory.
Let named learn a new trust anchor through RFC 5011, or inspect /run/named/managed-keys.bind.
Reboot.
The managed-keys state is gone, and named falls back to the compiled-in bind.keys.

### Expected behaviour


BIND’s working directory persists across reboots, as it does on other distributions (Debian uses /var/cache/bind, Fedora/RHEL /var/named), so RFC 5011 state, secondary zones and journals survive.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.0, NixOS, 26.05 (Yarara), 26.05.20261020.cd4ea8d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos-26.05, nixos-hardware"`
 - channels(joe): `"nixpkgs-unstable"`
 - nixpkgs: `/nix/store/x605rbj3d9bjxd3zdnqy0iphq7g6ly50-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/583374
