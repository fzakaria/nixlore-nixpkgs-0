From: "juliadin" <juliadin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.pipx
Date: Wed, 20 May 2026 17:36:47 +0000
Message-ID: <522307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522307
X-GitHub-Login: juliadin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

try and build current version of  the package
Build will fail in check stage

Hydra lookup is timing out.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
564     def test_parse_specifier_for_metadata(package_spec_in, package_or_url_correct, valid_spec, monkeypatch, root):
565         monkeypatch.chdir(root)
566         if valid_spec:
567             package_or_url = parse_specifier_for_metadata(package_spec_in)
568 >           assert package_or_url == package_or_url_correct
569 E           AssertionError: assert 'my-project[c...myproject.git' == 'my-project[c...myproject.git'
570 E
571 E             - my-project[cli]@ git+ssh://git@bitbucket.org/my-company/myproject.git
572 E             + my-project[cli] @ git+ssh://git@bitbucket.org/my-company/myproject.git
573 E             ?                +
574
575 tests/test_package_specifier.py:118: AssertionError
576 ----------------------------- Captured stderr call -----------------------------
577 pipx >(_parsed_package_to_package_or_url:119): ⚠  Ignoring environment markers (python_version < "3.8") in package
578     specification. Use pipx options to specify this type of information.
579 pipx >(_parsed_package_to_package_or_url:139): cleaned package spec: my-project[cli] @ git+ssh://git@bitbucket.org/my-company/myproject.git
580 ------------------------------ Captured log call -------------------------------
581 WARNING  pipx.package_specifier:package_specifier.py:119 ⚠  Ignoring environment markers (python_version < "3.8") in package
582     specification. Use pipx options to specify this type of information.
583 INFO     pipx.package_specifier:package_specifier.py:139 cleaned package spec: my-project[cli] @ git+ssh://git@bitbucket.org/my-company/myproject.git
584 =========================== short test summary info ============================
585 SKIPPED [2] tests/test_interpreter.py:23: Looks for Python.exe
586 SKIPPED [2] tests/test_interpreter.py:41: Looks for Python.exe
587 SKIPPED [2] tests/test_interpreter.py:59: Looks for Python.exe
588 FAILED tests/test_package_specifier.py::test_fix_package_name[nox@https://github.com/ambv/black/archive/18.9b0.zip-black-black@ https://github.com/ambv/b>
589 FAILED tests/test_package_specifier.py::test_fix_package_name[nox[extra]@https://github.com/ambv/black/archive/18.9b0.zip-black-black[extra]@ https://git>
590 FAILED tests/test_package_specifier.py::test_parse_specifier_for_metadata[nox@git+https://github.com/cs01/nox.git@5ea70723e9e6-nox@ git+https://github.co>
591 FAILED tests/test_package_specifier.py::test_parse_specifier_for_metadata[black@https://github.com/ambv/black/archive/18.9b0.zip-black@ https://github.co>
592 FAILED tests/test_package_specifier.py::test_parse_specifier_for_metadata[black @ https://github.com/ambv/black/archive/18.9b0.zip-black@ https://github.>
593 FAILED tests/test_package_specifier.py::test_parse_specifier_for_metadata[black[extra] @ https://github.com/ambv/black/archive/18.9b0.zip-black[extra]@ h>
594 FAILED tests/test_package_specifier.py::test_parse_specifier_for_metadata[my-project[cli] @ git+ssh://git@bitbucket.org/my-company/myproject.git ; python>
595 =========== 7 failed, 78 passed, 6 skipped, 265 deselected in 11.09s ===========
```
### Additional context

some of the tests of the package seem to fail

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.9, NixOS, 26.05 (Yarara), 26.05.20260520.d99b013`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/julia/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/julia/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/julia/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/julia/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/julia/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/dkg15fqgldf1fl0asczs6fkh6yp72fxl-lix-2.94.2/share`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/4rg99msfmkk9gppakagpgkzcixwg7yxq-source`

### Notify maintainers

@yshym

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
GitHub: https://github.com/NixOS/nixpkgs/issues/522307
