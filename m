From: "tecosaur" <tecosaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.13-flask-bcrypt
Date: Sun, 23 Nov 2025 03:01:13 +0000
Message-ID: <464167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464167
X-GitHub-Login: tecosaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Use `python3Packages.flask-bcrypt` as an input.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/313873801

### Relevant log output

```console
error: Cannot build '/nix/store/xzpn6npmqjpkcpfd3risv3wgbh0f08v6-python3.13-flask-bcrypt-1.0.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/sqiwj8dy1g7w2i6vd6yhkx4cqwx1rh3x-python3.13-flask-bcrypt-1.0.1-dist
         /nix/store/wyzmvk4h5jix07bfda6m61fg3fpdyjm3-python3.13-flask-bcrypt-1.0.1
       Last 25 log lines:
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: flask_bcrypt
       > Running phase: unittestCheckPhase
       > Executing unittestCheckPhase
       > unittest flags: ''
       > ....E.........
       > ======================================================================
       > ERROR: test_long_password (test_bcrypt.BasicTestCase.test_long_password)
       > Test bcrypt maximum password length.
       > ----------------------------------------------------------------------
       > Traceback (most recent call last):
       >   File "/build/source/test_bcrypt.py", line 65, in test_long_password
       >     self.assertTrue(self.bcrypt.check_password_hash(pw_hash, 'A' * 80))
       >                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
       >   File "/build/source/flask_bcrypt.py", line 225, in check_password_hash
       >     return hmac.compare_digest(bcrypt.hashpw(password, pw_hash), pw_hash)
       >                                ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
       > ValueError: password cannot be longer than 72 bytes, truncate manually if necessary (e.g. my_password[:72])
       >
       > ----------------------------------------------------------------------
       > Ran 14 tests in 1.494s
       >
       > FAILED (errors=1)
       For full logs, run:
         nix log /nix/store/xzpn6npmqjpkcpfd3risv3wgbh0f08v6-python3.13-flask-bcrypt-1.0.1.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.5-1-default, openSUSE Tumbleweed, noversion, nobuild`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Determinate Nix 3.6.8) 2.29.1`
 - nixpkgs: `/nix/store/hbmffmfg8gnp2ahfw29w1y4avzqsliyn-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/464167
