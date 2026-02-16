From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backort release-25.11] ntpd-rs: 1.6.2 -> 1.7.1
Date: Mon, 16 Feb 2026 21:58:04 +0000
Message-ID: <491179.c3910669397@nixpkgs.nixlore.dev>
In-Reply-To: <491179@nixpkgs.nixlore.dev>
References: <491179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491179#issuecomment-3910669397
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adamcstephens Have you been ntpd-rs on master in #490937? I'm seeing some issues with the tests here and on master:

```
ntpd-rs> failures:
ntpd-rs> 
ntpd-rs> ---- daemon::ntp_source::tests::test_deny_stops_poll stdout ----
ntpd-rs> 
ntpd-rs> thread 'daemon::ntp_source::tests::test_deny_stops_poll' (4167) panicked at ntpd/src/daemon/ntp_source.rs:753:13:
ntpd-rs> assertion failed: timestamp.is_some()
ntpd-rs> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
ntpd-rs> 
ntpd-rs> ---- daemon::ntp_source::tests::test_timeroundtrip stdout ----
ntpd-rs> 
ntpd-rs> thread 'daemon::ntp_source::tests::test_timeroundtrip' (4169) panicked at ntpd/src/daemon/ntp_source.rs:712:35:
ntpd-rs> called `Option::unwrap()` on a `None` value
ntpd-rs> 
ntpd-rs> 
ntpd-rs> failures:
ntpd-rs>     daemon::ntp_source::tests::test_deny_stops_poll
ntpd-rs>     daemon::ntp_source::tests::test_timeroundtrip
ntpd-rs> 
ntpd-rs> test result: FAILED. 61 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.81s
ntpd-rs> 
ntpd-rs> error: test failed, to rerun pass `-p ntpd --lib`
```

Is this something caused by my environment?
