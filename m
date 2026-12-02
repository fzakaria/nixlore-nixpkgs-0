From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gettext: questionable vendored binary blob
Date: Wed, 02 Dec 2026 13:08:47 +0000
Message-ID: <596598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596598
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

`${gettext.doc}/share/doc/gettext/examples/build-aux/csharpexec-test.exe` is a vendored binary originating in `gettext-tools/m4/csharpexec-test.exe` in the source tarball.

### Steps to reproduce

`nix-build -A gettext.doc --print-out-paths` and `file /nix/store/<...>/share/doc/gettext/examples/build-aux/csharpexec-test.exe`

Found while testing https://github.com/NixOS/nixpkgs/pull/596565

### Minimal reproducer
```nix

```
### Expected behaviour

`gettext` should probably not vendor any binaries, and if it does it should set `meta.sourceProvenance` to say as much.

### Screenshots

_No response_

### Relevant log output
```console
Executing removeBinaryBlobsHook
removing binary ./gettext-tools/m4/csharpexec-test.exe with magic application/vnd.microsoft.portable-executable; charset=binary...
Finished removeBinaryBlobsHook
```
### Additional context

Found while specifically looking for vendored binary blobs. This being an exe, i think we can just remove (and skip installation) of this file.

### System metadata

N.A.
nixpkgs revision was b23987819326db6bcc18c1d76c34b783c1b2d456

### Notify maintainers

@zimbatm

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
GitHub: https://github.com/NixOS/nixpkgs/issues/596598
