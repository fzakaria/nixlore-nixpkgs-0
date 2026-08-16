From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: badkeys
Date: Sun, 16 Aug 2026 11:30:31 +0000
Message-ID: <553294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553294
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The `badkeys` python package fails its tests on `nixos-unstable`. Specifically, the `tests/test_rsainvalid.py::test_rsainvalid` test fails with an AssertionError. This is likely due to recent updates to its `cryptography` dependency in `nixpkgs`.

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix build --impure --expr '(import <nixpkgs> {}).badkeys'`

### Expected behavior

Tests should pass successfully.

### Additional context
```
> =================================== FAILURES ===================================
> ________________________ TestRSAInvalid.test_rsainvalid ________________________
>
> self = <tests.test_rsainvalid.TestRSAInvalid testMethod=test_rsainvalid>
>
>     def test_rsainvalid(self):
>         with open(f"{TDPATH}rsa-e1.key") as f:
>             key = f.read()
>         r = badkeys.checkpubkey(key, checks=["rsainvalid"])
> >       self.assertTrue("rsainvalid" in r["results"])
> E       AssertionError: False is not true
>
> tests/test_rsainvalid.py:14: AssertionError
```
### Notify maintainers

@getchoo @NixOS/ngi

---
GitHub: https://github.com/NixOS/nixpkgs/issues/553294
