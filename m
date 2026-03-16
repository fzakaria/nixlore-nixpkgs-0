From: "ratoncionix" <ratoncionix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: electron-unwrapped: fails to build: 39-angle-patchdir.patch fails (breaks heroic)
Date: Mon, 16 Mar 2026 19:16:26 +0000
Message-ID: <500487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500487
X-GitHub-Login: ratoncionix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

`electron-unwrapped-39.8.2` is currently failing to build on the unstable channel. The builder exits with code 1 because `39-angle-patchdir.patch` fails to apply to `electron/patches/config.json` (Hunk #1 FAILED at 14).

Because of this, packages that depend on this specific Electron version, such as `heroic`, are broken.


### Steps to reproduce

Simply try to run or build `heroic` (or the affected `electron` package directly) from the flake:

```bash
nix run nixpkgs#heroic

### Expected behaviour

The patches should apply cleanly, allowing electron and its dependents like heroic to build and run successfully.

### Screenshots

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/z80dglj9c6x9b3zgjnmlq10gbd1nd4ds-electron-unwrapped-39.8.2.drv'.
       Reason: builder failed with exit code 1.
       [...]
       > applying patch /nix/store/mplyzscbw4g4fbfr9bhvy1wsncnpjfbv-39-angle-patchdir.patch
       > patching file electron/patches/config.json
       > Hunk #1 FAILED at 14.
       > 1 out of 1 hunk FAILED -- saving rejects to file electron/patches/config.json.rej
       For full logs, run:
         nix log /nix/store/z80dglj9c6x9b3zgjnmlq10gbd1nd4ds-electron-unwrapped-39.8.2.drv
error: Cannot build '/nix/store/shfmxwizhkx0zf5pj027a0sv95x13ajq-heroic-unwrapped-2.20.1.drv'.
       Reason: 1 dependency failed.
```

### Additional context

_No response_

### System metadata

- system: `x86_64-linux` 
- host os: `NixOS 26.05`
- multi-user?: `yes`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/500487
