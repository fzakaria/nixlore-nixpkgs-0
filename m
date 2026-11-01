From: "kywby" <kywby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] anydesk: split patchelf invocation for non-PIE binary
Date: Sun, 01 Nov 2026 09:04:00 +0000
Message-ID: <581673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581673
X-GitHub-Login: kywby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

AnyDesk ships its `anydesk` binary as a non-PIE `ET_EXEC`. The current `postFixup` patches the interpreter and the RPATH in a **single** `patchelf` invocation, which corrupts the program headers: the resulting binary segfaults immediately inside the dynamic loader.

Reproduced locally with `anydesk` 8.1.0 (amd64, x86_64-linux):

```
# single patchelf call
$ ./anydesk --version
Segmentation fault (core dumped)

# two separate calls (rpath first, then interpreter)
$ ./anydesk --version
8.1.0
```

This change splits the call into two passes and documents why. No version bump.

## Things done

- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] Tested compilation of the package
  - [x] Tested execution of the resulting binary (`./result/bin/anydesk --version`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/581673
base-commit: 12ddab1e3c9bea8077df15045db8e42af3744414
