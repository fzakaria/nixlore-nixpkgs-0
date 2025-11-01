From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openobserve: 0.14.7 -> 0.15.1
Date: Sat, 01 Nov 2025 00:09:15 +0000
Message-ID: <440990.c3475272734@nixpkgs.nixlore.dev>
In-Reply-To: <440990@nixpkgs.nixlore.dev>
References: <440990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440990#issuecomment-3475272734
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting a different error right now:

```
test result: ok. 1740 passed; 0 failed; 5 ignored; 0 measured; 2 filtered out; finished in 5.08s

     Running unittests src/main.rs (target/x86_64-unknown-linux-gnu/release/deps/openobserve-a67d311fad759fe2)

running 12 tests
test tests::test_compression_encoding_configuration ... ok
test tests::test_duration_calculations ... ok
test tests::test_log_formatting_patterns ... ok
test tests::test_resource_key_value_creation ... ok
test tests::test_server_configuration_limits ... ok
test tests::test_socket_addr_parsing ... ok
test tests::test_telemetry_event_creation ... ok
test tests::test_thread_id_atomic_operations ... ok
test tests::test_enable_tracing_error_handling ... ok
test tests::test_setup_logs ... FAILED
test tests::test_oneshot_channel_communication ... ok
test tests::test_signal_handling_patterns ... ok

failures:

---- tests::test_setup_logs stdout ----

thread 'tests::test_setup_logs' panicked at /build/openobserve-0.15.1-vendor/tracing-subscriber-0.3.19/src/util.rs:91:14:
failed to set global default subscriber: SetGlobalDefaultError("a global default trace dispatcher has already been set")
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


failures:
    tests::test_setup_logs

test result: FAILED. 11 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s

error: test failed, to rerun pass `--bin openobserve`
```

Happens everytime, and with 0.15.3 also. Will try to skip this test.
