From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: anki
Date: Sun, 02 Aug 2026 15:07:34 +0000
Message-ID: <548443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548443
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix build nixpkgs/a5cbcfe954791221bfffe2307f7d1a1bf61a871e#anki

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/340423929

### Relevant log output
```console
DEBUG Searching for a compatible version of idna (*)
DEBUG Selecting: idna==3.18 [compatible] (idna-3.18-py3-none-any.whl)
INFO add_decision: Id::<PubGrubPackage>(14) @ 3.18 without checking dependencies    
DEBUG Searching for a compatible version of iniconfig (*)
DEBUG No compatible version found for: iniconfig
INFO Start conflict resolution because incompat satisfied:
   iniconfig * is forbidden    
INFO prior cause: root ==0a0.dev0 is forbidden    
  × No solution found when resolving dependencies:
  ╰─▶ Because iniconfig was not found in the cache and you require iniconfig,
      we can conclude that your requirements are unsatisfiable.

hint: Packages were unavailable because the network was disabled. When the network is disabled, registry packages may only be read from the cache.
```
### Additional context

- Bisects to 6707c51bb916a843fd2572184e3dbb1c4585c3db (https://github.com/NixOS/nixpkgs/pull/548060)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.5, NixOS, 26.11 (Zokor), 26.11.20260801.f8e81fc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.1`
 - nixpkgs: `/nix/store/rd48ndrz172kxrfaz90yc2qyxsxl9ajx-source`

### Notify maintainers

@euank
@junestepp
@oxij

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
GitHub: https://github.com/NixOS/nixpkgs/issues/548443
