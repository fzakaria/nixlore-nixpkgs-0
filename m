From: "paradx" <paradx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.hdf5plugin
Date: Tue, 20 Jan 2026 16:23:07 +0000
Message-ID: <481997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481997
X-GitHub-Login: paradx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

nix-shell -p python313Packages.hdf5plugin

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/319270450

### Relevant log output

```console
testBlosc (hdf5plugin.test.TestHDF5PluginRW.testBlosc)
Write/read test with blosc filter plugin ... /nix/store/gidygr7l2i5kckd3zv9kfjcymxcycw6y-stdenv-linux/setup: line 1765:  1618 Segmentation fault         (core dumped) python test/test.py
```

### Additional context

It fails when running the tests for the blosc2 compression algorithm. 
(since it also fails for python314Packages.hdf5plugins I believe it might be a issue in the underlying test or library affected (python-blosc2, that was also updated 2 weeks ago). 
The hdf5plugin's latest source change that is 4 month old so it is likely a problem with blosc2 python library. 

Maybe changing the tests or skipping a single failing test would work to get it compiling again.

 

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.64, NixOS, 26.05 (Yarara), 26.05pre925861.ffbc9f8cbaac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - channels(root): `"nixos, nixos-unstable"`
 - nixpkgs: `/nix/store/9yzh0hf9mq844amfsypl08d8ywysksv1-nixos/nixos`

### Notify maintainers

@pbsds 
or maybe @risicle ? 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/481997
