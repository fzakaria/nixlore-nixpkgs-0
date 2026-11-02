From: "yueyinqiu" <yueyinqiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mihomo-tui: init at 0.6.0
Date: Mon, 02 Nov 2026 07:01:12 +0000
Message-ID: <547113.c6571151064@nixpkgs.nixlore.dev>
In-Reply-To: <547113@nixpkgs.nixlore.dev>
References: <547113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547113#issuecomment-6571151064
X-GitHub-Login: yueyinqiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello! It seems that some tests can't getting passed in the sandbox (were they introduced in the new version?):

```
test widgets::shortcut::tests::shortcut_macro_testcases ... ok
test widgets::shortcut::tests::shortcuts_full_width_adds_pad_width_per_shortcut ... ok
test config::runtime::tests::save_writes_runtime_file ... ok

failures:

---- api::stream::reconnecting_stream_tests::create_stream_reconnects_after_abrupt_disconnect stdout ----
2026-11-02T06:49:54.740169Z  WARN rustls_platform_verifier::verification::others: Error loading CA root certificate: failed to read PEM from file: No such file or directory (os error 2) at '/no-cert-file.crt'

thread 'api::stream::reconnecting_stream_tests::create_stream_reconnects_after_abrupt_disconnect' (7539) panicked at src/api/test_support.rs:10:23:
called `Result::unwrap()` on an `Err` value: Fail to build client

Caused by:
    0: builder error
    1: unexpected error: No CA certificates were loaded from the system

---- api::stream::reconnecting_stream_tests::create_stream_retries_after_stalled_handshake stdout ----
2026-11-02T06:49:54.740174Z  WARN rustls_platform_verifier::verification::others: Error loading CA root certificate: failed to read PEM from file: No such file or directory (os error 2) at '/no-cert-file.crt'

thread 'api::stream::reconnecting_stream_tests::create_stream_retries_after_stalled_handshake' (7541) panicked at src/api/test_support.rs:10:23:
called `Result::unwrap()` on an `Err` value: Fail to build client

Caused by:
    0: builder error
    1: unexpected error: No CA certificates were loaded from the system

---- app::tests::disabled_runtime_config_does_not_create_or_modify_sidecar stdout ----
2026-11-02T06:49:54.740173Z  WARN rustls_platform_verifier::verification::others: Error loading CA root certificate: failed to read PEM from file: No such file or directory (os error 2) at '/no-cert-file.crt'

thread 'app::tests::disabled_runtime_config_does_not_create_or_modify_sidecar' (7545) panicked at src/app.rs:317:37:
called `Result::unwrap()` on an `Err` value: Fail to build client

Caused by:
    0: builder error
    1: unexpected error: No CA certificates were loaded from the system

---- api::tests::unix_socket::rest_request_uses_unix_socket_without_secret stdout ----
2026-11-02T06:49:54.740123Z DEBUG mihomo_tui::api: mihomo-secret is ignored for IPC API transport
2026-11-02T06:49:54.740169Z  WARN rustls_platform_verifier::verification::others: Error loading CA root certificate: failed to read PEM from file: No such file or directory (os error 2) at '/no-cert-file.crt'

thread 'api::tests::unix_socket::rest_request_uses_unix_socket_without_secret' (7544) panicked at src/api/test_support.rs:10:23:
called `Result::unwrap()` on an `Err` value: Fail to build client

Caused by:
    0: builder error
    1: unexpected error: No CA certificates were loaded from the system
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- api::stream::reconnecting_stream_tests::create_stream_uses_unix_socket stdout ----
2026-11-02T06:49:54.740123Z DEBUG mihomo_tui::api: mihomo-secret is ignored for IPC API transport
2026-11-02T06:49:54.740172Z  WARN rustls_platform_verifier::verification::others: Error loading CA root certificate: failed to read PEM from file: No such file or directory (os error 2) at '/no-cert-file.crt'

thread 'api::stream::reconnecting_stream_tests::create_stream_uses_unix_socket' (7542) panicked at src/api/test_support.rs:10:23:
called `Result::unwrap()` on an `Err` value: Fail to build client

Caused by:
    0: builder error
    1: unexpected error: No CA certificates were loaded from the system

---- api::stream::reconnecting_stream_tests::create_stream_reconnects_after_close stdout ----
2026-11-02T06:49:54.740655Z  WARN rustls_platform_verifier::verification::others: Error loading CA root certificate: failed to read PEM from file: No such file or directory (os error 2) at '/no-cert-file.crt'

thread 'api::stream::reconnecting_stream_tests::create_stream_reconnects_after_close' (7540) panicked at src/api/test_support.rs:10:23:
called `Result::unwrap()` on an `Err` value: Fail to build client

Caused by:
    0: builder error
    1: unexpected error: No CA certificates were loaded from the system


failures:
    api::stream::reconnecting_stream_tests::create_stream_reconnects_after_abrupt_disconnect
    api::stream::reconnecting_stream_tests::create_stream_reconnects_after_close
    api::stream::reconnecting_stream_tests::create_stream_retries_after_stalled_handshake
    api::stream::reconnecting_stream_tests::create_stream_uses_unix_socket
    api::tests::unix_socket::rest_request_uses_unix_socket_without_secret
    app::tests::disabled_runtime_config_does_not_create_or_modify_sidecar

test result: FAILED. 177 passed; 6 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s

error: test failed, to rerun pass `--bin mihomo-tui`
```
