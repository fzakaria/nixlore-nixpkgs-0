From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `helix` on `staging` branch
Date: Sun, 22 Feb 2026 12:51:10 +0000
Message-ID: <493016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493016
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Some helix-specific `tree-sitter` derivation now fails to build grammars:

```
$ nix build github:NixOS/nixpkgs/staging#helix
...
error: Cannot build '/nix/store/7hpgas2s5cljvm75x57v69pxw2wdwk5j-tree-sitter-beancount-f3741a3.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/asggd5vc9614lg9qrxga2s10fad99cbj-tree-sitter-beancount-f3741a3
       Last 5 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/jhpm6yp08qrhjwnji57rvb214zk6jm5w-source
       > source root is source
       > Running phase: patchPhase
       > rm: cannot remove 'tree-sitter.json': No such file or directory
       For full logs, run:
         nix log /nix/store/7hpgas2s5cljvm75x57v69pxw2wdwk5j-tree-sitter-beancount-f3741a3.drv
```

Slightly shorter reproducer:

```
$ nix build github:NixOS/nixpkgs/staging#helix.tree-sitter-grammars.tree-sitter-beancount
error: Cannot build '/nix/store/7hpgas2s5cljvm75x57v69pxw2wdwk5j-tree-sitter-beancount-f3741a3.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/asggd5vc9614lg9qrxga2s10fad99cbj-tree-sitter-beancount-f3741a3
       Last 5 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/jhpm6yp08qrhjwnji57rvb214zk6jm5w-source
       > source root is source
       > Running phase: patchPhase
       > rm: cannot remove 'tree-sitter.json': No such file or directory
       For full logs, run:
         nix log /nix/store/7hpgas2s5cljvm75x57v69pxw2wdwk5j-tree-sitter-beancount-f3741a3.drv
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/7hpgas2s5cljvm75x57v69pxw2wdwk5j-tree-sitter-beancount-f3741a3.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/asggd5vc9614lg9qrxga2s10fad99cbj-tree-sitter-beancount-f3741a3
       Last 5 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/jhpm6yp08qrhjwnji57rvb214zk6jm5w-source
       > source root is source
       > Running phase: patchPhase
       > rm: cannot remove 'tree-sitter.json': No such file or directory
       For full logs, run:
         nix log /nix/store/7hpgas2s5cljvm75x57v69pxw2wdwk5j-tree-sitter-beancount-f3741a3.drv
```

### Additional context

There were a few changes in` tree-sitter` packaging in `staging` that probably broke the `helix` workarounds.

### System metadata

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.9, NixOS, 26.05 (Yarara), 26.05.20260222.3b640ab`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.5+1`
 - channels(root): `""`
 - channels(slyfox): `""`
 - nixpkgs: `/nix/store/vvxm0ikkg5jy584zk9ghkrrcs6mydja9-source`
```

### Notify maintainers

@aciceri @danth @90-008 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/493016
