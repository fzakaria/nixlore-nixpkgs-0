From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ntpd-rs
Date: Mon, 16 Mar 2026 21:06:10 +0000
Message-ID: <497682.c4070595226@nixpkgs.nixlore.dev>
In-Reply-To: <497682@nixpkgs.nixlore.dev>
References: <497682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497682#issuecomment-4070595226
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is an [unreleased upstream commit](https://github.com/pendulum-project/ntpd-rs/commit/1df0cc959248612faf705f2fd69f53057fd0372e) which fixes the issue (by updating the certificates used for the tests).

@gmacon I applied the patch, but it seems like there are other tests also failing.  Any idea why?

```
failures:

---- daemon::ntp_source::tests::test_deny_stops_poll stdout ----

thread 'daemon::ntp_source::tests::test_deny_stops_poll' (4460) panicked at ntpd/src/daemon/ntp_source.rs:753:13:
assertion failed: timestamp.is_some()
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- daemon::ntp_source::tests::test_timeroundtrip stdout ----

thread 'daemon::ntp_source::tests::test_timeroundtrip' (4462) panicked at ntpd/src/daemon/ntp_source.rs:712:35:
called `Option::unwrap()` on a `None` value

---- daemon::server::tests::test_server_serves stdout ----

thread 'daemon::server::tests::test_server_serves' (4465) panicked at ntpd/src/daemon/server.rs:331:14:
called `Result::unwrap()` on an `Err` value: Elapsed(())


failures:
    daemon::ntp_source::tests::test_deny_stops_poll
    daemon::ntp_source::tests::test_timeroundtrip
    daemon::server::tests::test_server_serves

test result: FAILED. 60 passed; 3 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.82s
```
