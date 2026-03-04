From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libzip: LZMA support disabled by default breaks Ark extracting LZMA-compressed zip archives
Date: Wed, 04 Mar 2026 00:15:04 +0000
Message-ID: <496396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496396
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

LZMA (and Bzip2 and Zstd) support is disabled in the `libzip` package following this discussion: https://github.com/NixOS/nixpkgs/pull/118464#issuecomment-813098084
LZMA-compressed zip files then cannot be extracted by Ark (and dolphin) which rely on libzip.

### Steps to reproduce

1. Open an LZMA-compressed zip archive in Ark. Sample: https://bugs.kde.org/attachment.cgi?id=109492
2. Click extract and confirm the destination
3.  Observe the error message `Failed to open '<file>': Compression method not supported`

### Expected behaviour

The files are sucessfully extracted from the archive.

### Screenshots

https://github.com/user-attachments/assets/eac47c6b-eef8-46f1-84e7-e4f1aee6e529

### Relevant log output
```console

```
### Additional context

In my opinion, the `libzip` derivation should default to enabling optional compression algorithms, as otherwise perfectly valid zip files are inaccessible to applications using it as a catch-all zip handler.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.13-xanmod1, NixOS, 26.05 (Yarara), 26.05pre955442.dd9b079222d4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/hmvzj2xxck058rk0gj945v8y5y7v8f31-nixos/nixos`

### Notify maintainers

@trofi (last updater)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/496396
