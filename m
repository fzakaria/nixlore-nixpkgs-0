From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsRocm: "The `_configDefinitions` argument is an internal interface and must not be combined with `config`." when used in `environment.systemPackages`
Date: Sun, 09 Aug 2026 17:04:22 +0000
Message-ID: <550852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550852
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When adding a package from the `pkgsRocm` set to `environment.systemPackages` you see the weird error from the subject:

```
error: The `_configDefinitions` argument is an internal interface and must not be combined with `config`.
```

### Steps to reproduce

add eg. `pkgsRocm.blender` to your `environment.systemPackages` and `dry-build` the config, see the error.

Weirdly enough, this does not happen when using eg. `nix build nixpkgs#pkgsRocm.blender`.

### Expected behaviour

The evaluation succeeds

### Screenshots

_No response_

### Relevant log output

I bisected this issue and found e701ff054bbfdcbd8bfefd4c53c6ab87edad2dd7 to be the bad commit.

```console
git bisect start
# status: waiting for both 'good' and 'bad' commits
# bad: [f13ff45afd1bb73e640eaa08a7066dbed07e3238] lakefs: 1.84.1 -> 1.85.0 (#549126)
git bisect bad f13ff45afd1bb73e640eaa08a7066dbed07e3238
# status: waiting for 'good' commit(s), 'bad' commit known
# good: [769fe393a7aeb2502047cd079a82dedc2bb7a031] wootility: 5.3.2 -> 5.4.1 (#543422)
git bisect good 769fe393a7aeb2502047cd079a82dedc2bb7a031
# good: [d21f352d632ede3f342bf7f73990d3df94931fdc] rocm-modules: regenerate release-attrPaths.json (#549365)
git bisect good d21f352d632ede3f342bf7f73990d3df94931fdc
# good: [9d620eefcd58acb5410da62b366485cee1b1105c] tutanota-desktop: add darwin support (#545357)
git bisect good 9d620eefcd58acb5410da62b366485cee1b1105c
# good: [c4f6a2a806c1d42f095505573aa23dc8381f2993] pinocchio, stl-to-obj, mptcpd, qgv, structuresynth, eigenrand, gruppled-black-cursors, gruppled-black-lite-cursors, osqp-eigen, mim-solvers, trlib, tsid, doxygen-awesome-css, fatrop, ipopt, ndcurves, sleqp, blasfeo, libigl, eiquadprog: rev -> tag (#549559)
git bisect good c4f6a2a806c1d42f095505573aa23dc8381f2993
# good: [0b6fa0fd9387146a0f7634f5400396b1a07deccc] prl-tools: 26.4.0-57513 -> 26.4.1-57516 (#550032)
git bisect good 0b6fa0fd9387146a0f7634f5400396b1a07deccc
# bad: [b45ced33e6c3e90e30218bc05f54687a8d87435a] python3Packages.alibabacloud-credentials: 1.0.10 -> 1.0.11 (#550122)
git bisect bad b45ced33e6c3e90e30218bc05f54687a8d87435a
# good: [1f5a62ea007185cc75f0596668d6824a052f06ed] flyctl: 0.4.75 -> 0.4.79 (#550016)
git bisect good 1f5a62ea007185cc75f0596668d6824a052f06ed
# good: [c6ecdde40449663856c60b5694b51e0925832452] diskwatch: 0.1.5 -> 0.1.6 (#549958)
git bisect good c6ecdde40449663856c60b5694b51e0925832452
# good: [655e41957b72ab60471a28244fd746f80940e7d3] trezor-suite: 26.7.2 -> 26.7.4 (#550001)
git bisect good 655e41957b72ab60471a28244fd746f80940e7d3
# bad: [a9066b6d60ef94a2f6c3c7f30c73883180bc76f0] Reapply "nixos/nixpkgs.config: make use of the module defined in config (#523622)
git bisect bad a9066b6d60ef94a2f6c3c7f30c73883180bc76f0
# good: [70f33be0b0ff3fc5c4c7265478450e7072f4be57] cinny-desktop: 4.12.5 -> 4.12.6
git bisect good 70f33be0b0ff3fc5c4c7265478450e7072f4be57
# bad: [e701ff054bbfdcbd8bfefd4c53c6ab87edad2dd7] Reapply "nixos/nixpkgs.config: make use of the module defined in config.nix"
git bisect bad e701ff054bbfdcbd8bfefd4c53c6ab87edad2dd7
# first 'bad' commit: [e701ff054bbfdcbd8bfefd4c53c6ab87edad2dd7] Reapply "nixos/nixpkgs.config: make use of the module defined in config.nix"
```

### Additional context

This is not my issue, but an issue that was reported by another user who needed help to debug the issue in the discord.


### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.5, NixOS, 26.11 (Zokor), 26.11.20260807.f13ff45`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.36.0pre20260808_85f1926`
 - channels(nmelzer): `""`
 - nixpkgs: `/nix/store/cc7ff4ysismx0c3778v8gc6b14plrz3z-source`

### Notify maintainers

@hsjobeki as they were the author of the offending commit.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/550852
