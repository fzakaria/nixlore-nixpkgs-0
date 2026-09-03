From: "zariel" <zariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python314Packages.pyqt5
Date: Thu, 03 Sep 2026 22:12:40 +0000
Message-ID: <559671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559671
X-GitHub-Login: zariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

  1. On `x86_64-linux`, build PyQt5 from the revision above:

`nix build --no-link 'github:NixOS/nixpkgs/9387b3fcc0c23c86661636da63faabad4235a0a6#python314Packages.pyqt5'`

  2. The build fails while generating the `PyQt5.QtCore` bindings.


### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/344246066

### Relevant log output

```console
This is the GPL version of PyQt 5.15.10 for Python 3.14.7 on linux.

Generating the QtCore bindings...

_in_process.py: ABI v12 is being targeted but the PyQt5.QtCore module doesn't support it

ERROR Backend subprocess exited when trying to invoke build_wheel
```

### Additional context

The nixpkgs expression currently exposes PyQt5 5.15.10 for Python 3.14 and does not mark it as broken.

PyQt5 is not a direct dependency of the application I was installing. It is pulled in through this dependency chain:

```
qmk 1.2.0
└── avrdude 8.2
  └── TeXLive documentation dependencies
      └── asymptote 3.09
          └── Python 3.14 environment
              └── PyQt5 5.15.10
```

The original system build fails because `qmk` is present in the system package list. The Qt/OpenGL configuration checks complete
successfully; the failure occurs during SIP/PyQt binding generation.

This appears related to the open [tracking issue for Python 3.14 failures](https://github.com/NixOS/nixpkgs/issues/475732), although PyQt5 is not currently listed there.

Upstream's [PyQt 5.15.10 release notes](https://riverbankcomputing.com/news/PyQt_v5.15.10_Released) state that this release added Python 3.12 support. The nixpkgs package source is [here](https://github.com/NixOS/nixpkgs/blob/9387b3fcc0c23c86661636da63faabad4235a0a6/pkgs/development/python-modules/pyqt/5.x.nix).



### System metadata

- system: `x86_64-linux`
- host OS: `NixOS 26.11 (Zokor), 26.11.20260829.e8be781`
- kernel: `Linux 7.2.2`
- multi-user?: `no`
- sandbox: `yes`
- Nix: `nix-env (Nix) 2.34.8`
- flake nixpkgs input: `9387b3fcc0c23c86661636da63faabad4235a0a6`


### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/559671
