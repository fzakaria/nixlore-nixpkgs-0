From: "matthiasdotsh" <matthiasdotsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsCross.mingwW64.openssl
Date: Wed, 25 Feb 2026 14:24:58 +0000
Message-ID: <494047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494047
X-GitHub-Login: matthiasdotsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

```bash
nix-build -A pkgs.pkgsCross.mingwW64.openssl
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/gr35jbnh2i49zlbzzmx63gxbj7jdhfln-openssl-x86_64-w64-mingw32-3.6.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/5mi9jn15xjrpmyvpxv06ip1qzfvgka81-openssl-x86_64-w64-mingw32-3.6.1-doc
         /nix/store/r0cqzmix025cn8zc7jcay16x50r7afzk-openssl-x86_64-w64-mingw32-3.6.1-man
         /nix/store/v27p0y03f92c1fvgji4g396gbzw1qwb3-openssl-x86_64-w64-mingw32-3.6.1-bin
         /nix/store/ws7h5czs99q1pp5pab765vj7xrjm9cq4-openssl-x86_64-w64-mingw32-3.6.1-dev
         /nix/store/x3cwnznn3fzv2ikw6rfx008pxiq2b652-openssl-x86_64-w64-mingw32-3.6.1
       Last 18 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/nl95ql07rlggvh6hy92ws4jh3fl3xlac-openssl-3.6.1.tar.gz
       > source root is openssl-3.6.1
       > setting SOURCE_DATE_EPOCH to timestamp 1769520834 of file "openssl-3.6.1/util/write-man-symlinks"
       > Running phase: patchPhase
       > applying patch /nix/store/sq4h6bqjx12v9whvm65pjss25hg1538q-nix-ssl-cert-file.patch
       > patching file crypto/x509/by_file.c
       > Hunk #1 succeeded at 53 with fuzz 1 (offset -1 lines).
       > applying patch /nix/store/cklrwbwi889pp2fdsswdjvn12sdy5i5j-openssl-disable-kernel-detection.patch
       > patching file Configure
       > Hunk #1 succeeded at 1856 with fuzz 1 (offset 142 lines).
       > applying patch /nix/store/i58agvhx8bmdjlspgkk4m3ylh5348iim-use-etc-ssl-certs.patch
       > patching file include/internal/common.h
       > Hunk #1 succeeded at 82 (offset -1 lines).
       > applying patch /nix/store/xczrbfyj389563yl4p13awjcjc0ljwdi-fix-mingw-linking.patch
       > patching file test/bioprinttest.c
       > Hunk #1 FAILED at 541.
       > 1 out of 1 hunk FAILED -- saving rejects to file test/bioprinttest.c.rej
```

### Additional context

I think this was introduced with https://github.com/NixOS/nixpkgs/pull/484463

### System metadata

```bash
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.87.2-microsoft-standard-WSL2, NixOS, 26.05 (Yarara), 26.05.20260217.0182a36`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.33.3`
 - nixpkgs: `/nix/store/dx2qikyb4dyb6hbdfywbmsyla0z5a1h3-source`
```

### Notify maintainers


@thillux 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494047
