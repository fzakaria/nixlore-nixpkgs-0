From: "Mozart409" <Mozart409@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nebula: tun.device length assertion is inverted, fails for every network with `tun.disable = true`
Date: Mon, 21 Sep 2026 08:57:45 +0000
Message-ID: <565467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565467
X-GitHub-Login: Mozart409
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Since #553699 (f1fb012c46d434d149dce43c7f48faf71d2e0108, "nixos/nebula: Add assertions against device names which are too long") the module contains:
```nix
assertion = !netCfg.tun.disable && builtins.stringLength netCfg.tun.device <= 15;
```
`!netCfg.tun.disable && …` is `false && …` whenever `tun.disable = true`, so the assertion fails for **every** device name on a tun-less network — including one that is 2 characters long. The error message blames the name length, which sends users looking in the wrong place:
```
Failed assertions:
- Network device names can't be longer than 15 chars.
  `config.services.nebula.networks.abcabc.tun.device` is set to "nebula.abcabc" which is above the limit.
  Please assign `tun.device` to something shorter.
```
### Steps to reproduce

Minimal config against current master (also reproduced on de0ba0a81b0f6eed798a97fdec6f03a754b9d966, 2026-09-10):
```nix
{
  services.nebula.networks.test = {
    enable = true;
    ca = "/etc/nebula/ca.crt";
    cert = "/etc/nebula/host.crt";
    key = "/etc/nebula/host.key";
    tun.disable = true;
    tun.device = "nb";   # 2 chars
  };
}
```
### Expected behaviour

The assertion is skipped when `tun.disable = true`

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

Happy to open a PR — it is a one-line change (`!a && b` → `a || b`). It would be good to also add a `tun.disable = true` case to the nebula NixOS test so this can't regress.

### System metadata

- nixpkgs: master as of 2026-09-21 and nixos-unstable de0ba0a81b0f6eed798a97fdec6f03a754b9d966
- nebula 1.10.3
- Introduced by: #553699 / f1fb012c46d434d149dce43c7f48faf71d2e0108

### Notify maintainers

@herbetom
@numinit

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/565467
