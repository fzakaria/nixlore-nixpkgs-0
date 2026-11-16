From: "daniellaing" <daniellaing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mailmerge: init at 2.3.0
Date: Mon, 16 Nov 2026 15:26:15 +0000
Message-ID: <584653.c6920727608@nixpkgs.nixlore.dev>
In-Reply-To: <584653@nixpkgs.nixlore.dev>
References: <584653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584653#issuecomment-6920727608
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Overall LGTM. NIce work. Welcome to Nixpkgs!

Thanks for the review!

I'm running into an issue with the tests: they are failing because the `mailmerge` program is invoked in the tests, but it is not found on the PATH when building with nix.

[This](https://github.com/awdeorio/mailmerge/blob/175ba60a09e7228582cc6fc34fbf832c6d93e5ee/tests/test_main_output.py#L188) is the problem line:

> `exit_code = os.system("mailmerge > mailmerge.out")`

This is the error it produces:
```
error: Cannot build '/nix/store/zgz6zrrjk2km0an4hkj2xk263f2bsjml-mailmerge-2.3.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/4abxh73f1fcd2r48i3r706yrwywy8hj5-mailmerge-2.3.0
         /nix/store/d2qvx9y1qgl0yzbpi2p81lh9ivlryygi-mailmerge-2.3.0-dist
       Last 25 log lines:
       > E       assert 32512 == 0
       >
       > tests/test_main_output.py:189: AssertionError
       > ----------------------------- Captured stderr call -----------------------------
       > sh: mailmerge: not found
       > =========================== short test summary info ============================
       > FAILED tests/test_main_output.py::test_stdout_utf8_redirect - assert 32512 == 0
       > ERROR tests/test_ratelimit.py::test_sendmail_ratelimit
       > ERROR tests/test_ratelimit.py::test_stdout_ratelimit
       > ERROR tests/test_sendmail_client.py::test_smtp
       > ERROR tests/test_sendmail_client.py::test_dry_run
       > ERROR tests/test_sendmail_client.py::test_no_dry_run
       > ERROR tests/test_sendmail_client.py::test_security_open
       > ERROR tests/test_sendmail_client.py::test_security_open_legacy
       > ERROR tests/test_sendmail_client.py::test_security_starttls
       > ERROR tests/test_sendmail_client.py::test_security_xoauth
       > ERROR tests/test_sendmail_client.py::test_security_xoauth_bad_username
       > ERROR tests/test_sendmail_client.py::test_security_plain
       > ERROR tests/test_sendmail_client.py::test_security_ssl
       > ERROR tests/test_sendmail_client.py::test_ssl_error
       > ERROR tests/test_sendmail_client.py::test_smtp_login_error
       > ERROR tests/test_sendmail_client.py::test_smtp_sendmail_error
       > ERROR tests/test_sendmail_client.py::test_socket_error
       > ERROR tests/test_sendmail_client.py::test_utf8smtp_recipient
       > =================== 1 failed, 94 passed, 17 errors in 0.76s ====================
       For full logs, run:
         nix log /nix/store/zgz6zrrjk2km0an4hkj2xk263f2bsjml-mailmerge-2.3.0.drv
```
Do you know how to fix that?

---

Edit: Nevermind, I worked it out.
