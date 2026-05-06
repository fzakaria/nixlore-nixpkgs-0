From: "sotormd" <sotormd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vaultwarden: webvault index.html is empty on aarch64-linux
Date: Wed, 06 May 2026 14:51:38 +0000
Message-ID: <517333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517333
X-GitHub-Login: sotormd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

As of the latest commit https://github.com/NixOS/nixpkgs/commit/9711ace54523b15f791c4d60c6a4ae4981688088, the `index.html` file is completely empty on `aarch64-linux`. This file appears to be normal on previous commits and on `x86_64-linux`.

This causes the web vault at `/` to return `200 OK` with an empty body, resulting in a blank page. Other endpoints such as `/alive` and `404` pages continue to work as expected.

No indication of anything going wrong in vaultwarden service logs.

### Steps to reproduce

Empty file on latest commit
```console
$ nix build github:nixos/nixpkgs/9711ace54523b15f791c4d60c6a4ae4981688088#vaultwarden-webvault
$ cat result/share/vaultwarden/vault/index.html
$
```
(or, with nixos-unstable)
```console
$ nix build github:nixos/nixpkgs/nixos-unstable#vaultwarden-webvault
$ cat result/share/vaultwarden/vault/index.html
$
```
Populated file on previous commit
```console
$ nix build github:nixos/nixpkgs/2e733c9abfe237a75b15b38c23042e322918dcd5#vaultwarden-webvault
$ cat result/share/vaultwarden/vault/index.html
[... content ...]
$
```
### Expected behaviour

File should be populated as earlier.

### Screenshots

https://github.com/user-attachments/assets/f1db73fa-d486-4600-92b3-a0a5700477fd

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.18.26, NixOS, 26.05 (Yarara), 26.05.20260505.549bd84`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.2`
 - nixpkgs: `/nix/store/h9wn92hv33sizprch7fcp16lfs1k3w5j-source`

### Notify maintainers

@dotlambda @SuperSandro2000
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
GitHub: https://github.com/NixOS/nixpkgs/issues/517333
