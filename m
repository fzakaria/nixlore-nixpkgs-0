From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntpd-rs: cleanup, fetch upstream certificates patch
Date: Mon, 16 Mar 2026 22:52:01 +0000
Message-ID: <500513.rc2943419504@nixpkgs.nixlore.dev>
In-Reply-To: <500513.patch.d8a7f344d2d9@nixpkgs.nixlore.dev>
References: <500513@nixpkgs.nixlore.dev> <500513.patch.d8a7f344d2d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500513#discussion_r2943419504
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntpd-rs/package.nix b/pkgs/by-name/nt/ntpd-rs/package.nix
> @@ -25,55 +25,60 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +  ];
> +
> +  # Remove after ntpd-rs > 1.7.1
> +  patches = [
> +    (fetchpatch2 {
> +      url = "https://github.com/pendulum-project/ntpd-rs/commit/1df0cc959248612faf705f2fd69f53057fd0372e.patch";
> +      sha256 = "sha256-2Yicq8P4TQJbhOSOVOXGmVAWEJdsDdaXKiQX40Z/oZY=";
> +    })

I had applied this patch the other day and tests failed. The same seems to happen here

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 500513`
Commit: `b5e1ec3dc29634f3ab4e6a9a7946fd685f03b96b`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- ntpd-rs
- ntpd-rs.man

---

Error logs: `x86_64-linux`

ntpd-rs
<pre>
---- daemon::ntp_source::tests::test_deny_stops_poll stdout ----

thread &#x27;daemon::ntp_source::tests::test_deny_stops_poll&#x27; (4460) panicked at ntpd/src/daemon/ntp_source.rs:753:13:
assertion failed: timestamp.is_some()

---- daemon::server::tests::test_server_serves stdout ----

thread &#x27;daemon::server::tests::test_server_serves&#x27; (4465) panicked at ntpd/src/daemon/server.rs:331:14:
called `Result::unwrap()` on an `Err` value: Elapsed(())

failures:
    daemon::ntp_source::tests::test_deny_stops_poll
    daemon::ntp_source::tests::test_timeroundtrip
    daemon::server::tests::test_server_serves

test result: FAILED. 60 passed; 3 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.81s

error: test failed, to rerun pass `-p ntpd --lib`</pre>
