From: "tecosaur" <tecosaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-security: 5.6.2 -> 5.7.0
Date: Thu, 20 Nov 2025 15:45:34 +0000
Message-ID: <461494.c3558752051@nixpkgs.nixlore.dev>
In-Reply-To: <461494@nixpkgs.nixlore.dev>
References: <461494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461494#issuecomment-3558752051
X-GitHub-Login: tecosaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running NixPkgs unstable 89c2b2330e733d6cdb5eae7b899326930c2c0648, which looks like it includes this commit. I get the impression that given that, I shouldn't be seeing this?

```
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
       > Ran 14 tests in 1.459s
       >
       > FAILED (errors=1)
       For full logs, run:
         nix log /nix/store/xzpn6npmqjpkcpfd3risv3wgbh0f08v6-python3.13-flask-bcrypt-1.0.1.drv
```
