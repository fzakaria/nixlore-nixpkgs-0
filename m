From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.trezor: broken build
Date: Fri, 19 Dec 2025 10:21:26 +0000
Message-ID: <472342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472342
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Affected nixpkgs versions
- Stable (25.11)
- Unstable

### Describe the bug

#### 1.
Evaluating the package fails due to CVE-2024-23342 in Python pkg ecdsa:
```bash
nix eval nixpkgs/nixos-25.11#python3Packages.trezor
```
Result:
```
error: Package ‘python3.13-ecdsa-0.19.1’ in «github:NixOS/nixpkgs/c6f52ebd45e5925c188d1a20119978aa4ffd5ef6»/pkgs/development/python-modules/ecdsa/default.nix:43 is marked as insecure, refusing to evaluate.


       Known issues:
        - CVE-2024-23342
```
In nix-bitcoin, we have a [workaround](https://github.com/fort-nix/nix-bitcoin/blob/f1ebb5d2cd10a6fd4b94e370ceec9a7b7a6e3cd7/pkgs/python-packages/default.nix#L37) for this.

#### 2.
When ignoring CVE-2024-23342, the build fails due to a dependency version error:
```bash
NIXPKGS_ALLOW_INSECURE=1 nix build --impure nixpkgs/nixos-25.11#python3Packages.trezor
```
Result:
```
> Executing pythonRuntimeDepsCheck
> Checking runtime dependencies for trezor-0.13.10-py3-none-any.whl
>   - click<8.2,>=7 not satisfied by version 8.2.1
```
### Notify maintainers

@np
@prusnak
@mmahut
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### Is this issue important to you?

_No response_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/472342
