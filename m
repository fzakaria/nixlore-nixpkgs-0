From: "SebastianStork" <SebastianStork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/adguardhome: pre-start script does not pass shellcheck
Date: Sun, 31 May 2026 17:10:20 +0000
Message-ID: <526424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526424
X-GitHub-Login: SebastianStork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

The preStart script does not pass the shellchecker when it's enabled:
```
error: Cannot build '/nix/store/rsb7cvyjmm9vr9mjdgs4hjsxy2pq4rv2-unit-script-adguardhome-pre-start.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/xa68y56p2dh6alwwnn5hm8c4x8mgn7xy-unit-script-adguardhome-pre-start
       Last 7 log lines:
       >
       > In /nix/store/xa68y56p2dh6alwwnn5hm8c4x8mgn7xy-unit-script-adguardhome-pre-start/bin/adguardhome-pre-start line 9:
       >    && [ "" = "1" ]; then
       >            ^-- SC2050 (warning): This expression is constant. Did you forget the $ on a variable?
       >
       > For more information:
       >   https://www.shellcheck.net/wiki/SC2050 -- This expression is constant. Did ...
       For full logs, run:
         nix log /nix/store/rsb7cvyjmm9vr9mjdgs4hjsxy2pq4rv2-unit-script-adguardhome-pre-start.drv
```

### Steps to reproduce

```nix
services.adguardhome.enable = true;

# either
systemd.services.adguardhome.enableStrictShellChecks = true;
# or
systemd.enableStrictShellChecks = true;
```

### Expected behaviour

The script should pass the shellcheck

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.10, NixOS, 26.05 (Yarara), 26.05.20260528.ec942ba`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/lff22h6g4kvy848a7z8prfb0cgmy2hgy-source`



### Notify maintainers

@rhoriguchi 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/526424
