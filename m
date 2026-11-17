From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: git.tests with `withBreakingChanges = true` and incoming default hash change
Date: Tue, 17 Nov 2026 14:54:07 +0000
Message-ID: <589545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/589545
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce
```bash
overlays=(
    # Disable build-time Git tests, since they take a while and aren't required.
    'final: prev: { git = prev.git.override { doInstallCheck = false; }; }'

    # Enable breaking changes, since we want to run tests with the Git v3 behaviour enabled
    'final: prev: { git = prev.git.override { withBreakingChanges = true; }; }'

    # Use the current tip of the main Git branch
    'final: prev: { git = prev.git.overrideAttrs { src = final.fetchFromGitHub { owner = "gitster"; repo = "git"; rev = "e1ec09b23c8e0deb21a0b95ac5996422277395d4"; hash = "sha256-H0jo9yRW/r84PBC569+TBrbqs9T2phAiBzULHJL/Hlg="; }; }; }'

    # Apply a minimal version of #570813 since we're not building from a release tarball
    'final: prev: { git = prev.git.overrideAttrs (prevAttrs: { preConfigure = prevAttrs.preConfigure or "" + "make configure"; nativeBuildInputs = prevAttrs.nativeBuildInputs ++ [ final.autoconf ]; }); }'

    # Add the incoming default hash patch
    # https://lore.kernel.org/git/20261113221753.3408862-1-sandals@crustytoothpaste.net/
    'final: prev: { git = prev.git.overrideAttrs (prevAttrs: { patches = prevAttrs.patches or [ ] ++ [ (final.fetchpatch2 { url = "https://lore.kernel.org/git/20261113221753.3408862-1-sandals@crustytoothpaste.net/raw"; hash = "sha256-wd5PdHj5xMKw4dp98E1tX9qKGdJI/SZsAlxPSO5xHxs="; }) ]; }); }'
)

# Turn the overlay array into a single argument to pass to nix-build
overlay_arg='['
for overlay in "${overlays[@]}"; do
    overlay_arg="$overlay_arg ($overlay)"
done
overlay_arg="$overlay_arg ]"

# Pick a fixed commit for determinism
export NIX_PATH=nixpkgs=https://releases.nixos.org/nixos/unstable/nixos-26.11pre1119549.d5cc68339997/nixexprs.tar.zst

nix-build '<nixpkgs>' --arg overlays "$overlay_arg" -A gitMinimal.tests.collect-rev
```
### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Initialized empty Git repository in /nix/store/bmxf277f56xp91n2wr59ad6xr0pmrcp7-collect-rev-nix-source-salted-jfpja61dr2yp/.git/
fatal: invalid refspec '+refs/tags/2.3.15^{}'
fatal: couldn't find remote ref 9d9dbe6ed05854e03811c361a3380e09183f4f4a
ERROR: `git fetch' failed.
This might be due to the dumb transfer protocol not supporting shallow fetch or no-tag cloning. Trying with `--tags' and without `--depth=1'...
fatal: mismatched algorithms: client sha256; server sha1
Unable to checkout 9d9dbe6ed05854e03811c361a3380e09183f4f4a from https://github.com/NixOS/nix.
```
### Additional context

Parent issue for tracking Git v3 breaking changes: #567918

This failure was anticipated by @clakoclast at https://github.com/NixOS/nixpkgs/issues/567918#issuecomment-6649138080. The failure only occurs with an upstream patch that hasn't yet made it into even the upstream "next" branch, but upstream clearly agree the current behaviour is a bug, so we can expect this patch or something like it to appear in Git v3. It therefore needs resolving before we can make Git v3 the default in Nixpkgs.

A simple fix would be to simply set the default hash format to sha1 before running `git init`, or to make it a configurable option. A better fix might be to work out what the correct hash format is by using `git clone` rather than the current behaviour of `fetchgit` running `git init` and `git fetch` as separate steps.

The build failure here is that, with Git v3 and without a fix, `fetchgit` and friends will stop being able to fetch sha1-based repositories. However it's probably worth also considering how we'll resolve #584087, which covers adding support for fetching sha256-based repositories.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33.2-microsoft-standard-WSL2, NixOS, 26.11 (Zokor), 26.11.20261030.1c89083`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/zgkk0imi2fznmsxxj9y9rhhjsf1fy2b6-source`

### Notify maintainers

 @andir, @balsoft, @kashw2, @me-and, @philiptaron, @pyrox0, @wmertens, @zivarah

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
GitHub: https://github.com/NixOS/nixpkgs/issues/589545
