From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python314Packages.verilogae
Date: Fri, 31 Jul 2026 04:20:46 +0000
Message-ID: <547634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547634
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nix-build -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/master.tar.gz -A python314Packages.verilogae '<nixpkgs>'`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/job/nixpkgs/unstable/python314Packages.verilogae.x86_64-linux/all

### Relevant log output
```console
Check whether the following modules can be imported: verilogae
/nix/store/f01vm6jha6n7sdavrvjir37a85jw0niz-python-imports-check-hook.sh/nix-support/setup-hook: line 6:  3375 Segmentation fault         (core dumped) ( cd "$pythonImportsCheckOutput" && /nix/store/hd3h6gjpy7pf5himwf8sfqb3108pz5ld-python3-3.14.2/bin/python3.14 -c 'import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))' ${pythonImportsCheck[*]} )
```
### Additional context

Known issue, and package was marked as failing for python3.14.
```
       error: verilogae-24.0.0mob-unstable-2025-07-21 not supported for interpreter python3.14
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.5, NixOS, 26.11 (Zokor), 26.11.20260727.ac1e6ad`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35pre20260619_f8bb823a`
 - nixpkgs: `/nix/store/j0pak1amk0343b6bkhb52w196mn9qypa-source`

### Notify maintainers

@NixOS/ngi for fixing `python314Packages.dmt-core`. (verilogae was core dependency init for dmt-core https://github.com/NixOS/nixpkgs/pull/336002)
@jasonodoom
@jleightcap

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
GitHub: https://github.com/NixOS/nixpkgs/issues/547634
