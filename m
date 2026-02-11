From: "mulatta" <mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skim: fix build by skipping flaky listen_* tests
Date: Wed, 11 Feb 2026 04:01:44 +0000
Message-ID: <489305.c3881996149@nixpkgs.nixlore.dev>
In-Reply-To: <489305@nixpkgs.nixlore.dev>
References: <489305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489305#issuecomment-3881996149
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While testing in `aarch64-dariwn`, `opt_nth_neb_oob` test failed, but i seems non-blocking ?
```
skim>   stderr ---
skim>     stored new snapshot /nix/var/nix/builds/nix-10509-575978610/source/tests/snapshots/options__opt_nth_neg_oob-2.snap.new
skim>
skim>     thread 'opt_nth_neg_oob' (5318522) panicked at /nix/var/nix/builds/nix-10509-575978610/skim-2.0.2-vendor/insta-1.46.3/src/runtime.rs:719:13:
skim>     snapshot assertion for 'opt_nth_neg_oob-2' failed in line 144
skim>     note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
skim>
skim>         PASS [   0.369s] skim::options opt_no_sort
skim>         PASS [   0.244s] skim::options opt_nth_oobA, 245 passed, 30 skipped
skim>   TRY 1 FAIL [   0.439s] skim::options opt_nth_4[9A, 246 passed, 30 skipped
skim>   stdout --- [ 00:00:00] skim::options opt_nth_1
skim>              [ 00:00:00] skim::options opt_nth_2
skim>     running 1 test00:00] skim::options opt_nth_4eg_1
skim>     To update snapshots run `cargo insta review`eg_1
skim>     Stopped on the first failure. Run `cargo insta test` to run all snapshots.
skim>     test opt_nth_4 ... FAILED::options opt_nth_neg_4_closed
skim>              [ 00:00:00] skim::options opt_nth_range_closed
skim>     failures:[ 00:00:00] skim::options opt_nth_neg_oob
skim>
skim>     failures:
skim>         opt_nth_4
skim>
skim>     test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 90 filtered out; finished in 0.43s
```
