From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.typed-argparse
Date: Mon, 03 Aug 2026 14:39:15 +0000
Message-ID: <548842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548842
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nix build --experimental-features 'nix-command flakes' github:NixOS/nixpkgs/148bab9c1c3c53136ecb44a6ea356a0ed5b39b06#python3Packages.typed-argparse`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/337042655

### Relevant log output
```console
>       assert expected_error_start in str(e.error)
E       assert "argument service: invalid choice: 'start' (choose from foo, bar)" in "argument service: invalid choice: 'start' (choose from 'foo', 'bar')"
E        +  where "argument service: invalid choice: 'start' (choose from 'foo', 'bar')" = str(ArgumentError(_StoreAction(option_strings=[], dest='service', nargs=None, const=None, default=None, type=<function _cr...bar'], required=True, help=None, metavar=None, deprecated=False), "invalid choice: 'start' (choose from 'foo', 'bar')"))
E        +    where ArgumentError(_StoreAction(option_strings=[], dest='service', nargs=None, const=None, default=None, type=<function _cr...bar'], required=True, help=None, metavar=None, deprecated=False), "invalid choice: 'start' (choose from 'foo', 'bar')") = <tests._testing_utils.ArgparseErrorWrapper object at 0x7ffff508c670>.error

tests/test_parser__subparsers.py:441: AssertionError
----------------------------- Captured stderr call -----------------------------
usage: python3.14 -m pytest [-h] {foo,bar} {start,stop} ...
python3.14 -m pytest: error: argument service: invalid choice: 'start' (choose from 'foo', 'bar')
=========================== short test summary info ============================
FAILED tests/test_parser.py::test_dynamic_choices - assert 'argument --f...se from a, b)' == "argument --f...rom 'a', 'b')"
FAILED tests/test_parser.py::test_literal__basics - assert 'argument --l...se from a, b)' == "argument --l...rom 'a', 'b')"
FAILED tests/test_parser.py::test_enum__basics[False] - assert 'argument --e...se from a, b)' == "argument --e...rom 'a', 'b')"
FAILED tests/test_parser.py::test_enum__basics[True] - assert 'argument --e...se from a, b)' == "argument --e...rom 'a', 'b')"
FAILED tests/test_parser__subparsers.py::test_subparsers_common_args__subparser_after_positional - assert "argument service: invalid choice: 'start' (choose from foo, bar)" i...
============ 5 failed, 133 passed, 7 skipped, 4 deselected in 0.58s ============
```
### Additional context

Seems likely related to typed-argparse/typed-argparse#82

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33.2-microsoft-standard-WSL2, NixOS, 26.11 (Zokor), 26.11.20260714.18b9261`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/klbzxibpzfh6qqvn78axh0373zl4kkrh-source`

### Notify maintainers

@me-and :/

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
GitHub: https://github.com/NixOS/nixpkgs/issues/548842
