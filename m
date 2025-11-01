From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openobserve: 0.14.7 -> 0.15.1
Date: Sat, 01 Nov 2025 19:59:52 +0000
Message-ID: <440990.c3476748817@nixpkgs.nixlore.dev>
In-Reply-To: <440990@nixpkgs.nixlore.dev>
References: <440990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440990#issuecomment-3476748817
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried building 0.15.3 and after 20 minutes on a 24 core box got this:
```
openobserve> failures:
openobserve> 
openobserve> ---- service::metadata::trace_list_index::tests::test_write stdout ----
openobserve> 
openobserve> thread 'service::metadata::trace_list_index::tests::test_write' panicked at src/service/metadata/trace_list_index.rs:181:14:
openobserve> called `Result::unwrap()` on an `Err` value: Message("Error getting schema: DbError# error error returned from database: (code: 1) no such table: meta performing operation on key /schema/default/metadata/trace_list_index")
openobserve> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
openobserve> 
openobserve> ---- service::logs::bulk::tests::test_ingest_basic_functionality stdout ----
openobserve> 
openobserve> thread 'service::logs::bulk::tests::test_ingest_basic_functionality' panicked at src/service/schema.rs:586:18:
openobserve> called `Result::unwrap()` on an `Err` value: Message("Error getting schema: DbError# error error returned from database: (code: 1) no such table: meta performing operation on key /schema/test-org/logs/test_stream")
openobserve> 
openobserve> 
openobserve> failures:
openobserve>     service::logs::bulk::tests::test_ingest_basic_functionality
openobserve>     service::metadata::trace_list_index::tests::test_write
openobserve> 
openobserve> test result: FAILED. 1744 passed; 2 failed; 5 ignored; 0 measured; 3 filtered out; finished in 1.06s
```

---


Closing in favor of #457421
