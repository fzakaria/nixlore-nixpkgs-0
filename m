From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openobserve: 0.14.7 -> 0.15.1
Date: Fri, 31 Oct 2025 22:39:15 +0000
Message-ID: <440990.c3475091173@nixpkgs.nixlore.dev>
In-Reply-To: <440990@nixpkgs.nixlore.dev>
References: <440990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440990#issuecomment-3475091173
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect something is kind of dodgy with the tests in openobserve. e.g. I just built 0.14.7 in my nixos config.

First attempt came up with database errors:

```
       last 25 log lines:
       > test service::search::tests::test_matches_by_partition_key_with_sql ... ok
       > test service::users::tests::test_post_user ... ok
       > test common::utils::auth::tests::test_is_root_user2 ... ok
       > test handler::http::auth::validator::tests::test_validate ... ok
       > test service::organization::tests::test_organization ... ok
       >
       > failures:
       >
       > ---- service::db::compact::files::tests::test_compact_files stdout ----
       >
       > thread 'service::db::compact::files::tests::test_compact_files' panicked at src/service/db/compact/files.rs:156:34:
       > called `Result::unwrap()` on an `Err` value: SqlxError# error returned from database: (code: 1) no such table: meta
       >
       > Caused by:
       >     0: error returned from database: (code: 1) no such table: meta
       >     1: (code: 1) no such table: meta
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       >
       >
       > failures:
       >     service::db::compact::files::tests::test_compact_files
       >
       > test result: FAILED. 251 passed; 1 failed; 4 ignored; 0 measured; 2 filtered out; finished in 0.05s
       >
       > error: test failed, to rerun pass `--lib`
       For full logs, run:
         nix log /nix/store/sjs5v573krh06hf3cf4ahs2dcdblj7hv-openobserve-0.14.7.drv
```

But second attempt worked fine. Suspect maybe a race condition or something.

(yes, I have been complaining about random rust compilation errors on a different box, the above was on a box I trust)

Anyway point is that the above compilation error might be an intermittent fault also, and nothing to do with those tests.
