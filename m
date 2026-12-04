From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: obsidian: broken after upgrading to 26.11
Date: Fri, 04 Dec 2026 21:23:58 +0000
Message-ID: <597668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597668
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

Running obsidian shows this error on startup:
```
Uncaught Exception TypeError: Cannot read properties of undefined (reading 'origin')
    at Function.<anonymous> (/nix/store/6366yhaf1w2xv8vivxbxraiq9da68yry-obsidian-1.15.1/share/obsidian/obsidian.asar/main.js:76:1098)
```
Also indexing is broken (never completes), files cannot be renamed, among other things.

### Steps to reproduce

- Run obsidian using the nixos-26.11 branch

### Minimal reproducer
```nix

```
### Expected behaviour

Obsidian starts without an error and everything works like it used to.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

Pinning electron to 43 (the same version [Obsidian seems to be using](https://obsidian.md/changelog/2026-11-12-desktop-v1.15.1/#:~:text=Electron)) fixes the issues:
```
(obsidian.override { electron = electron_43; })
```
### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.66, NixOS, 26.11 (Zokor), 26.11.20261202.ddb397f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(sephi): `""`
 - nixpkgs: `/nix/store/20f0xzpzcavf2jd768lkr8w958c1bykc-source`
 ```
### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/597668
