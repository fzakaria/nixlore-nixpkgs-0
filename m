From: "io12" <io12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `python3.withPackages (ps: [ ps.spacy ])`
Date: Tue, 25 Nov 2025 01:13:09 +0000
Message-ID: <464762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464762
X-GitHub-Login: io12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

```sh
nix repl
```

```nix
:lf nixpkgs
:b legacyPackages.x86_64-linux.python3.withPackages (ps: [ ps.spacy ])
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/ymk1p0grr0bk5shssm0h0xf1pwg6hn1w-python3-3.13.9-env.drv'.
       Reason: builder failed with exit code 25.
       Output paths:
         /nix/store/zkj5wv36klgmk4rl20z0cb4mz0yzpqa4-python3-3.13.9-env
       Last 5 log lines:
       > pkgs.buildEnv error: two given paths contain a conflicting subpath:
       >   `/nix/store/37dz9zfk9cr0xg593r5j40cfy7xna65k-python3.13-typer-slim-0.19.2/lib/python3.13/site-packages/typer/__pycache__/utils.cpython-313.pyc' and
       >   `/nix/store/djaw23wybxqmldvya28m324992v1q1ih-python3.13-typer-0.19.2/lib/python3.13/site-packages/typer/__pycache__/utils.cpython-313.pyc'
       > hint: this may be caused by two different versions of the same package in buildEnv's `paths` parameter
       > hint: `pkgs.nix-diff` can be used to compare derivations
       For full logs, run:
         nix log /nix/store/ymk1p0grr0bk5shssm0h0xf1pwg6hn1w-python3-3.13.9-env.drv
```

### Additional context

The `spacy` package depends on `typer` and `weasel`, but `weasel` now depends on `typer-slim`, and these are conflicting.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.56-hardened1, NixOS, 25.11 (Xantusia), 25.11.20251122.050e09e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(user): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/lrp7nzx3k8myna6hr9vz0liqmqxmkysk-source`

### Notify maintainers

@GaetanLepage @sarahec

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
GitHub: https://github.com/NixOS/nixpkgs/issues/464762
