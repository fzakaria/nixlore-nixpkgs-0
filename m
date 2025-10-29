From: "VictorEngmarkHexagon" <VictorEngmarkHexagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3-anyio: test_single_thread flaky
Date: Wed, 29 Oct 2025 07:15:00 +0000
Message-ID: <456675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456675
X-GitHub-Login: VictorEngmarkHexagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I only noticed this once out of many builds, but it looks like this test is flaky, asserting the wrong active thread count.

Caveat: This was run in a heavily customised Nix environment (closed source), so it's possible that it's only reproducible within this environment. Feel free to close if that's too unlikely to be relevant for the regular build.

### Steps to reproduce

`nix build .#.legacyPackages.x86_64-linux.python3Packages.anyio`

### Expected behaviour

No test failures

### Screenshots

_No response_

### Relevant log output
```console
_____________ TestBlockingPortalProvider.test_single_thread[trio] ______________
[gw4] linux -- Python 3.12.11 /nix/store/24cbchz8vxsyczb6l5zxvnakd3yrgcah-python3-3.12.11/bin/python3.12
tests/test_to_thread.py:321: in test_single_thread
    assert threading.active_count() == active_threads_before
E   assert 4 == 5
E    +  where 4 = <function active_count at 0x7ffff711f740>()
E    +    where <function active_count at 0x7ffff711f740> = threading.active_count
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.51, NixOS, 25.05 (Warbler), 25.05.20251010.7e297dd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/7wf5s8skd51jfiym9j6mahxdk6b4ka9b-source`

### Notify maintainers

@mweinelt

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
GitHub: https://github.com/NixOS/nixpkgs/issues/456675
