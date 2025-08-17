From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: bash
Date: Sun, 17 Aug 2025 08:51:40 +0000
Message-ID: <434415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434415
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

With nixpkgs at 32f313e49e42f715491e1ea7b306a87c16fe0388 and no substitutes enabled, bash currently fails to build as of the 30th of July using the following command:

```
nix --option substitute false build github:NixOS/nixpkgs/32f313e49e42f715491e1ea7b306a87c16fe0388#bash
```

If you happen to have the final output cached already, this can also be reproduced by selecting a more exotic target architecture:

```
nix --option substitute false build github:NixOS/nixpkgs/32f313e49e42f715491e1ea7b306a87c16fe0388#pkgsCross.aarch64-multiplatform.pkgsStatic.bash
```

It appears that the tarball upstream got updated post-release to... feature updated Georgian translations?

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: hash mismatch in fixed-output derivation '/nix/store/90174g32754nmm772r7xdkh5ak22hwqq-bash-5.3.tar.gz.drv':
         specified: sha256-Yt1JxEw5ntGz9/cx6Hp4IzTYNPCOCYo18sh1R9Xbsmk=
            got:    sha256-DVzYaWX4aaJs9k9Lcb57lvkKO6iz104n6OnZ1VUPMbo=
```

### Additional context

xz-utils and all, I'm not sure if "simply update the hash" is the solution here.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.41, NixOS, 25.11 (Xantusia), 25.11.20250806.c2ae88e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/l98x43ylm65fckcml3fmcsxlyf748qkc-source`

### Notify maintainers

None?

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/434415
