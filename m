From: "ntninja" <ntninja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: matrix-synapse: Build failure for 25.11 package
Date: Thu, 11 Jun 2026 22:13:04 +0000
Message-ID: <530874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530874
X-GitHub-Login: ntninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

NixOS old-stable (25.11)

### Describe the bug

I’m not allowed to select old-stable/deprecated above, but it still should be buildable until that release is removed:
```commands
-> # nix-build '<nixpkgs>' -A pkgs.matrix-synapse
these 3 derivations will be built:
  /nix/store/20aykzzp29sbj19xvr1yxsksph7p8l29-matrix-synapse-1.154.0.drv
  /nix/store/bqcq0qmsl6z0b0dr4ksnz945k1crkh25-python3-3.13.12-env.drv
  /nix/store/9s3ql5i3r3wcr0chnjx5hbvcrmg06mzn-matrix-synapse-wrapped-1.154.0.drv
building '/nix/store/bqcq0qmsl6z0b0dr4ksnz945k1crkh25-python3-3.13.12-env.drv'...
building '/nix/store/20aykzzp29sbj19xvr1yxsksph7p8l29-matrix-synapse-1.154.0.drv'...
created 221 symlinks in user environment
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/pqwnq46daknk91av05c9bqsqa73v4hpz-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tox.ini"
Running phase: patchPhase
substituteStream() in derivation matrix-synapse-1.154.0: ERROR: pattern attrs\>=26.1.0\,\!=21.1.0 doesn't match anything in file 'pyproject.toml'
error: Cannot build '/nix/store/20aykzzp29sbj19xvr1yxsksph7p8l29-matrix-synapse-1.154.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/4hx3y1c7anxnzxxavsjzdyph72cs6cl0-matrix-synapse-1.154.0-dist
         /nix/store/slvzzfrrdcxvsck2i2filggqrsrs2h3b-matrix-synapse-1.154.0
error: Cannot build '/nix/store/9s3ql5i3r3wcr0chnjx5hbvcrmg06mzn-matrix-synapse-wrapped-1.154.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3m8my3y2nj4977j4hjnv8jazdw7f646m-matrix-synapse-wrapped-1.154.0
```
### Steps to reproduce

`nixos-rebuild switch` with `{opt}services.matrix-synapse.enable = true;` or command above.

### Expected behaviour

Should build.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.78, NixOS, 25.11 (Xantusia), 25.11.11422.25f538306313`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.5`
 - channels(root): `"nixos-25.11, nixos-unstable"`
 - nixpkgs: `/nix/store/30fa573saa60gxxy1sr879kyajxmj824-nixos-25.11/nixos`

### Notify maintainers

@sumnerevans @Ma27 @fadenb @mguentner @D4ndellion @NickCao @teutat3s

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
GitHub: https://github.com/NixOS/nixpkgs/issues/530874
