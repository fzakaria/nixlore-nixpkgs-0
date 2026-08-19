From: "ETCaton" <ETCaton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: diffoscope
Date: Wed, 19 Aug 2026 05:03:44 +0000
Message-ID: <554181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554181
X-GitHub-Login: ETCaton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Attempt to build `diffoscope` on current `master`

`nix build --file . diffoscope` / `nix-build -A diffoscope`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/342428277

### Relevant log output

```console
tests/comparators/test_deb.py::test_compare_non_existing PASSED          [ 10%]
tests/comparators/test_deb.py::test_compare_different_compression PASSED [ 10%]
```

### Additional context

It is technically a build hang rather than failure but not a bug report since it blocks evaluation finishing; unclear cause but I would recommend evaluating a working build and setting `timeout` when running this to interrupt it at some reasonable amount above that; it's not the fastest build in the world but not 3 hours slow

On my machine a good run takes 1m 50s; a few runs of `jj bisect run --range 26.05..master -- fish -c 'timeout 1200 nix-build -A diffoscope'` pointed at https://github.com/NixOS/nixpkgs/pull/514199 (which fails for a different reason) and https://github.com/NixOS/nixpkgs/pull/551684 (which seems unrelated), so this may just be flakey

### System metadata

```
fetching path input 'path:/nix/store/s63crq0fdnlvgv84vgj64vy9wlksj18h-source'
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.6.0, macOS 26.6.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/etcaton/.config/nix/nix.conf:/Users/etcaton/.nix-profile/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/4dw2mganmnsxy31wyjll1vrn3gp5x345-lix-2.95.2/share`
 - nixpkgs: `/nix/store/s63crq0fdnlvgv84vgj64vy9wlksj18h-source`

```

### Notify maintainers

@danielfullmer @mdaniels5757 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/554181
