From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.deal
Date: Fri, 02 Jan 2026 15:09:07 +0000
Message-ID: <476255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476255
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

- `nix build --no-link -L github:NixOS/nixpkgs#python313Packages.deal`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/318246306

### Relevant log output
```console
error: builder for '/nix/store/2hp9y3daia3lvxrdalxc7gzj8l498w83-python3.13-deal-4.24.5.drv' failed with exit code 1;
       last 25 log lines:
       > tests/test_linter/test_transformer.py::test_transformer_raises[\n        class A:\n            @property\n            @deal.safe\n            def f(self):\n                pass\n        ---\n        class A:\n            @property\n            @deal.safe\n            def f(self):\n                pass\n    ]
       > tests/test_linter/test_transformer.py::test_transformer_raises[\n        class A:\n            @staticmethod\n            def f(self):\n                1/0\n        ---\n        class A:\n            @deal.raises(ZeroDivisionError)\n            @staticmethod\n            def f(self):\n                1/0\n    ]
       > tests/test_linter/test_transformer.py::test_transformer_raises[\n        class A:\n            @unknown(\n                hi,\n            )\n            def f(self):\n                1/0\n        ---\n        class A:\n            @deal.raises(ZeroDivisionError)\n            @unknown(\n                hi,\n            )\n            def f(self):\n                1/0\n    ]
       >   /build/source/deal/linter/_func.py:129: DeprecationWarning: importing 'FunctionDef' from 'astroid' is deprecated and will be removed in v5, import it from 'astroid.nodes' instead
       >     if isinstance(stmt, astroid.FunctionDef):
       >
       > tests/test_linter/test_transformer.py::test_transformer_raises[\n        class A:\n            @property\n            def f(self):\n                1/0\n        ---\n        class A:\n            @property  # type: ignore[misc]\n            @deal.raises(ZeroDivisionError)\n            def f(self):\n                1/0\n    ]
       > tests/test_linter/test_transformer.py::test_transformer_raises[\n        class A:\n            @property\n            @deal.safe\n            def f(self):\n                pass\n        ---\n        class A:\n            @property\n            @deal.safe\n            def f(self):\n                pass\n    ]
       > tests/test_linter/test_transformer.py::test_transformer_raises[\n        class A:\n            @staticmethod\n            def f(self):\n                1/0\n        ---\n        class A:\n            @deal.raises(ZeroDivisionError)\n            @staticmethod\n            def f(self):\n                1/0\n    ]
       > tests/test_linter/test_transformer.py::test_transformer_pure[\n        @property\n        def f():\n            return 1\n        ---\n        @property  # type: ignore[misc]\n        @deal.pure\n        def f():\n            return 1\n    ]
       >   /build/source/deal/linter/_extractors/contracts.py:84: DeprecationWarning: importing 'AssignName' from 'astroid' is deprecated and will be removed in v5, import it from 'astroid.nodes' instead
       >     if not isinstance(expr, astroid.AssignName):  # pragma: no cover
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/test_linter/test_extractors/test_exceptions_stubs.py::test_marhsmallow_stubs - AssertionError: assert () == (<class 'ValueError'>,)
       >
       >   Right contains one more item: <class 'ValueError'>
       >
       >   Full diff:
       >   + ()
       >   - (
       >   -     <class 'ValueError'>,
       >   - )
       > ==== 1 failed, 960 passed, 1 skipped, 44 deselected, 6386 warnings in 8.06s ====
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 26.05 (Yarara), 26.05.20251230.4f3c273`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux, riscv64-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/lima/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/lima/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/lima/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/lima/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/lima/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/hfbys577ayqpvgwa0dws7kllr0hcbl94-gnome-settings-daemon-49.1/etc/xdg/nix/nix.conf:/nix/store/hfbys577ayqpvgwa0dws7kllr0hcbl94-gnome-settings-daemon-49.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/azv639a070gjjjr2h0bld6kf30xxr65y-lix-2.94.0/share`
 - channels(root): `"home-manager, nixos, nixos-hardware"`
 - nixpkgs: `/run/current-system/nixpkgs`

### Notify maintainers

@gador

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
GitHub: https://github.com/NixOS/nixpkgs/issues/476255
