From: "zspher" <zspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zathura: missing link numbering
Date: Tue, 09 Jun 2026 18:13:32 +0000
Message-ID: <530031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530031
X-GitHub-Login: zspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

zathura link number overlay (press `f` and look at links) is missing.

I've managed to track down the PR causing the issue: https://github.com/NixOS/nixpkgs/pull/520766. The PR sets `__structuredAttrs = true;` which removes the `webp-pixbuf-loader` and `gdk-pixbuf-loaders.cache` dependencies which seems to be required for link numbering.

### Steps to reproduce

1. open a pdf file (e.g.  https://www.bu.edu/math/files/2013/08/tikzpgfmanual.pdf) with zathura
2. press `f`
3. look for number overlay

### Expected behaviour

there should be a number overlay

### Screenshots

numbered links missing:
https://github.com/user-attachments/assets/25c3da80-aa28-4e1b-9791-3627a430e5da

numbered links present:

https://github.com/user-attachments/assets/7bdbff86-9be6-4e50-a670-19a3d3728de2

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.32, NixOS, 26.05 (Yarara), 26.05.20260523.2991645`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2

### Notify maintainers

---
@MithicSpirit @TethysSvensson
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
GitHub: https://github.com/NixOS/nixpkgs/issues/530031
