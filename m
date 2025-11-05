From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opencv4: opencv4.tests.opencv4-tests fails to build due to hash mismatch on `staging` branch
Date: Wed, 05 Nov 2025 01:12:39 +0000
Message-ID: <458673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458673
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

One of `opencv4`'s package tests, `opencv4.tests.opencv4-tests`, fails to build due to hash mismatch.

```console
$ nix build --no-link --print-out-paths -L .?ref=origin/master#opencv4.tests.opencv4-tests
source> 
source> trying https://github.com/opencv/opencv_extra/archive/refs/tags/4.12.0.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source> 100  482M    0  482M    0     0  3940k      0 --:--:--  0:02:05 --:--:-- 2986k
source> unpacking source archive /build/download.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/bmnd7s1qsw92c05bys0bzp7cw6c2pznc-source.drv':
         specified: sha256-EqlGlemztYlk03MX1LAviArWT+OA3/qL3jfgHYC+SP8=
            got:    sha256-f8PZyFLdfixt1ApjMc9Cvj9nfEaDRUszSeEfCsWziis=
error: 1 dependencies of derivation '/nix/store/zd94za4qcfn74ggclhhd0vji682mfhfh-opencv4-tests.drv' failed to build
```

### Steps to reproduce

1. At the Nixpkgs project root, check out commit 192e7c987adf on the `staging` branch.
2. Build `opncv4.tests.opencv4-tests`.
3. See has mismatching error.

### Expected behaviour

`opencv4.tests.opencv4-tests` builds successfully on the `staging` branch.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.55, NixOS, 25.05 (Warbler), 25.05.20251027.daf6dc4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/l6dvcwx15645vi6dj9i8b3h7w4dzai0p-source`

### Notify maintainers

@basvandijk

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/458673
