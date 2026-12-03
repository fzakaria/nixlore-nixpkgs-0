From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: domocitz.src
Date: Thu, 03 Dec 2026 15:56:21 +0000
Message-ID: <597096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597096
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce
```bash
git switch --detach 478c8314389e  # Current nixpkgs-unstable
nix-build --pure -A domoticz.src  # Probably succeeds because the result is cached
nix-build --pure -A domoticz.src --check  # Fails
```
### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Cloning into '/nix/store/f409yspgpkfg26ah6zdy3g0h1244fcfb-source/extern/sqlite-amalgamation'...
fatal: could not read Username for 'https://github.com': No such device or address
fatal: clone of 'https://github.com/algoritnl/sqlite-cmake.git' into submodule path '/nix/store/f409yspgpkfg26ah6zdy3g0h1244fcfb-source/extern/sqlite-amalgamation' failed
```
### Additional context

Hydra isn't reporting a build failure because this is an FOD derivation that previously built successfully.

The problem seems to be upstream references a submodule at <https://github.com/algoritnl/sqlite-cmake>, and that repository doesn't exist any more.

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.18.52, NixOS, 27.05 (Axolotl), 27.05.20261127.78cc855`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/b2w5xp6kjll9sfyg6mk4hw7819ln1mjl-source`

### Notify maintainers

@LennyPenny, @nuxeh

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/597096
