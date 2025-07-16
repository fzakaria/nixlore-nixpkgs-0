From: "jjpe" <jjpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python313Packages.fabric: tests fails with an AssertionError
Date: Wed, 16 Jul 2025 17:30:33 +0000
Message-ID: <425850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425850
X-GitHub-Login: jjpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The package `python-3.13` fails with the AssertionError below.
I don't have python3 in my pkgs list ATM, but the issue still persists:

### Steps to reproduce

Just rebuild NixOS - that's how I bumped into this issue.

### Expected behaviour

Successful rebuild

### Screenshots

_No response_

### Relevant log output
```console
❯ sudo nixos-rebuild switch --flake ~/host-config-flakes/lear/#lear
warning: Git tree '/home/j/host-config-flakes' is dirty
building the system configuration...
warning: Git tree '/home/j/host-config-flakes' is dirty
error: builder for '/nix/store/xdlrzs0qln6wbly585hc5jcdhiwjd9l9-python3.13-fabric-3.2.2.drv' failed with exit code 1;
       last 25 log lines:
       > E       AssertionError: assert False
       > E        +  where False = isinstance(<MagicMock name='SSHClient()._policy' id='140737289301232'>, AutoAddPolicy)
       > E        +    where <MagicMock name='SSHClient()._policy' id='140737289301232'> = <MagicMock name='SSHClient()' id='140737290461136'>._policy
       > E        +      where <MagicMock name='SSHClient()' id='140737290461136'> = <Connection host=host>.client
       > E        +        where <Connection host=host> = Connection('host')
       >
       > tests/connection.py:68: AssertionError
       > =============================== warnings summary ===============================
       > tests/transfer.py: 34 warnings                                                                                                        >   /build/fabric-3.2.2/fabric/testing/fixtures.py:119: DeprecationWarning: Call to deprecated class MockSFTP. (This class has been merged with `MockRemote` which can now handle SFTP mocking too. Please switch to it!) -- Deprecated since version 3.2.
       >     mock = MockSFTP(autostart=False)
       >
       > tests/_util.py::support_path
       >   /nix/store/ph3p7mxby03m784hk4w6gjw0km8gsczf-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/python.py:163: PytestReturnNotNoneWarning: Expected None, but tests/_util.py::support_path returned <contextlib._GeneratorContextManager object at 0x7ffff489d630>, which will be an error in a future version of pytest.  Did you mean to use `assert` instead of `return`?
       >     warnings.warn(
       >
       > tests/_util.py::faux_v1_env
       >   /nix/store/ph3p7mxby03m784hk4w6gjw0km8gsczf-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/python.py:163: PytestReturnNotNoneWarning: Expected None, but tests/_util.py::faux_v1_env returned {'always_use_pty': True, 'forward_agent': False, 'gateway': None, 'host_string': 'localghost', 'key_filename': None, 'no_agent': False, 'password': None, 'port': 22, 'ssh_config_path': None, 'sudo_password': 'nope', 'sudo_prompt': None, 'timeout': None, 'use_ssh_config': False, 'user': 'localuser', 'warn_only': False}, which will be an error in a future version of pytest.  Did you mean to use `assert` instead of `return`?
       >     warnings.warn(
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/connection.py::Connection_::basic_attributes::client_defaults_to_a_new_SSHClient - AssertionError: assert False
       > FAILED tests/connection.py::Connection_::known_hosts_behavior::defaults_to_auto_add - AssertionError: assert False
       > ===== 2 failed, 317 passed, 6 skipped, 80 deselected, 36 warnings in 1.31s =====
       For full logs, run:
         nix log /nix/store/xdlrzs0qln6wbly585hc5jcdhiwjd9l9-python3.13-fabric-3.2.2.drv
error: 1 dependencies of derivation '/nix/store/6hdnximnykc8ygjbgnl9g3q5zpxh77c5-python3.13-azure-cli-2.75.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jbb9lcafr7z8kk20xnvqdd0garwgqrhh-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zk8yvcpkq47ffdjbh1vhfdgfh3daafbi-nixos-system-lear-25.11.20250714.62e0f05.drv' failed to build
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/j/host-config-flakes/lear#nixosConfigurations."lear".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.11 (Xantusia), 25.11.20250621.4206c4c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos"`
 - channels(j): `"nixos-22.11"`
 - nixpkgs: `/nix/store/si3k775n94ax09w3cjgc5hr2vjs84v7m-source`

### Notify maintainers

 @natsukium

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/425850
