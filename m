From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/systemd-boot-builder: Failure partway during shutil.copyfile leaves bad file that is not fixed on rerun
Date: Thu, 18 Sep 2025 17:04:54 +0000
Message-ID: <444066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444066
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

If `systemd-boot-builder.py` fails mid-way when copying a file during `nixos-rebuild boot`, the partially copied file is left there. On next `nixos-rebuild boot`, the truncated file is left there and assumed to be correct, leading to boot failure.

To avoid this `systemd-boot-builder.py` should implement copying files as copying to a temporary file name first, and then renaming, instead of using `shutil.copyfile` directly. 

### Steps to reproduce

- Almost run out of space in `/boot`
- `nixos-rebuild boot`, which expectedly fails with ENOSPC in the middle of copying some file
- Clean out some old generations and files in `/boot`
- `nixos-rebuild boot`


### Expected behaviour

A new complete file is written

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

This is not a theoretical issue, @iopq and @WenSimEHRP really ran into this problem

### System metadata

(I don't know because I didn't run into this personally. Shouldn't be necessary though.)

### Notify maintainers

@JulienMalka 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/444066
