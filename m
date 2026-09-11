From: "hesprs" <hesprs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zerobyte: fails to build with Bun 1.4
Date: Fri, 11 Sep 2026 14:01:15 +0000
Message-ID: <562299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562299
X-GitHub-Login: hesprs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The package fails to build under `bun` 1.4.2.

### Steps to reproduce

1. Try to build `zerobyte` with Bun 1.4.2.
2. It fails.

### Expected behaviour

It succeeds to build.

### Screenshots

_No response_

### Relevant log output

```console
building '/nix/store/j8d5zh37g2ybh6ibkphlwp8zgm3l17n2-zerobyte-node_modules-0.42.0.drv'...
Running phase: buildPhase
bun install v1.4.2 (744846f84)
1598 packages installed [27.27s]
buildPhase completed in 31 seconds
Running phase: installPhase
error: hash mismatch in fixed-output derivation '/nix/store/j8d5zh37g2ybh6ibkphlwp8zgm3l17n2-zerobyte-node_modules-0.42.0.drv':
         specified: sha256-4fMmwxknyj2jwDyooT3WAzHXW2J5uxi6LsHdOoFte0k=
            got:    sha256-GHLJ04D+f7uzWhFDxWVP++XGF2tPziMcfYrgaz2oQL8=
error: Cannot build '/nix/store/kd45l73yn5caljfycziawqwh5bkjl9zb-zerobyte-0.42.0.drv'.
       Reason: 1 dependency failed.
Cannot build '/nix/store/7hjqqi3sb892wiqgjjmwyjb4yr7ypyda-review-shell.drv'.
       Reason: 1 dependency failed.
1 package failed to build:
zerobyte
error: build log of '/nix/store/kd45l73yn5caljfycziawqwh5bkjl9zb-zerobyte-0.42.0.drv^*' is not available
```

### Additional context

#557765 init'ed `zerobyte` with `nixpkgs` Bun version 1.3.13.

Bun `node_modules` installation behavior changes between `1.3` and `1.4`. Causes `node_modules` hash mismatch.

### System metadata

I got this bug when running `nixpkgs-review-gha` for #556047. I don't have a real `aarch64-linux` machine. But I think this is clear enough that do not need the system metadata.

### Notify maintainers

@pbek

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
GitHub: https://github.com/NixOS/nixpkgs/issues/562299
