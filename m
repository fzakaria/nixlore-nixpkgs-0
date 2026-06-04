From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/networking: bridge interface reload does not pass shellcheck
Date: Thu, 04 Jun 2026 01:32:58 +0000
Message-ID: <527811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527811
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When setting `systemd.enableStrictShellChecks = true;` with a bridge interface build fails. 

```nix
error: Cannot build '/nix/store/gdrghfmaq93a03c2q4i9g4swixrnviz6-unit-script-br0-netdev-reload.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/7wr3sv9zrm7c2x0lkawrhb5mj7ch1w9b-unit-script-br0-netdev-reload
       Last 12 log lines:
       >
       > In /nix/store/7wr3sv9zrm7c2x0lkawrhb5mj7ch1w9b-unit-script-br0-netdev-reload/bin/br0-netdev-reload line 9:
       > for interface in `cat /run/br0.interfaces`; do
       >                  ^-----------------------^ SC2013 (info): To read lines rather than words, pipe/redirect to a 'while read' loop.
       >                  ^-----------------------^ SC2006 (style): Use $(...) notation instead of legacy backticks `...`.
       >
       > Did you mean:
       > for interface in $(cat /run/br0.interfaces); do
       >
       > For more information:
       >   https://www.shellcheck.net/wiki/SC2013 -- To read lines rather than words, ...
       >   https://www.shellcheck.net/wiki/SC2006 -- Use $(...) notation instead of le...
       For full logs, run:
         nix log /nix/store/gdrghfmaq93a03c2q4i9g4swixrnviz6-unit-script-br0-netdev-reload.drv
```

Failing line: https://github.com/NixOS/nixpkgs/blob/0cc225cd89f626405ed62c8d15994d9d59a243aa/nixos/modules/tasks/network-interfaces-scripted.nix#L434

### Steps to reproduce

```nix
systemd.enableStrictShellChecks = true;

networking.bridges.br0.interfaces = [ "eth0" ];
```

### Expected behaviour

Shellcheck should pass

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.10, NixOS, 26.11 (Zokor), 26.11.20260531.331800d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/3a2vdn5i7vd2wl654xs8nb52jf1v6cbh-source`
```

### Notify maintainers

- @rnhmjoj 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/527811
