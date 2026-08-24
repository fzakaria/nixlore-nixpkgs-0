From: "abezukor" <abezukor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kache: init at 0.13.0
Date: Mon, 24 Aug 2026 22:46:52 +0000
Message-ID: <549316.c5402531112@nixpkgs.nixlore.dev>
In-Reply-To: <549316@nixpkgs.nixlore.dev>
References: <549316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549316#issuecomment-5402531112
X-GitHub-Login: abezukor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran `nixpkgs-review pr 549316` on x86_64-linux. Build succeeds but checkPhase fails — 11 tests in `planner_client::tests` and `remote_backend::tests` panic
```
failures:

---- planner_client::tests::test_resolve_prefetch_plan_with_config_errors_on_bad_status stdout ----

thread 'planner_client::tests::test_resolve_prefetch_plan_with_config_errors_on_bad_status' (6389) panicked at src/planner_client.rs:198:9:
assertion failed: err.to_string().contains("error status")

---- planner_client::tests::test_resolve_prefetch_plan_with_config stdout ----

thread 'planner_client::tests::test_resolve_prefetch_plan_with_config' (6388) panicked at src/planner_client.rs:169:14:
called `Result::unwrap()` on an `Err` value: building planner client

Caused by:
    0: builder error
    1: unexpected error: No CA certificates were loaded from the system

---- planner_client::tests::test_resolve_prefetch_plan_with_do_nothing_disposition stdout ----

thread 'planner_client::tests::test_resolve_prefetch_plan_with_do_nothing_disposition' (6390) panicked at src/planner_client.rs:224:14:
called `Result::unwrap()` on an `Err` value: building planner client

Caused by:
    0: builder error
    1: unexpected error: No CA certificates were loaded from the system

---- remote_backend::tests::get_never_returns_a_body_shorter_than_content_length stdout ----

thread 'remote_backend::tests::get_never_returns_a_body_shorter_than_content_length' (6480) panicked at src/remote_backend.rs:882:57:
called `Result::unwrap()` on an `Err` value: reqwest::Error { kind: Builder, source: General("No CA certificates were loaded from the system") }

---- remote_backend::tests::s3_operator_builds_with_profile_and_custom_endpoint stdout ----

thread 'remote_backend::tests::s3_operator_builds_with_profile_and_custom_endpoint' (6483) panicked at src/remote_backend.rs:1017:41:
S3 operator builds without network I/O: building S3 HTTP client

Caused by:
    0: builder error
    1: unexpected error: No CA certificates were loaded from the system

---- remote_backend::tests::s3_wire_does_not_treat_no_such_bucket_as_a_cache_miss stdout ----

thread 'remote_backend::tests::s3_wire_does_not_treat_no_such_bucket_as_a_cache_miss' (6484) panicked at src/remote_backend.rs:882:57:
called `Result::unwrap()` on an `Err` value: reqwest::Error { kind: Builder, source: General("No CA certificates were loaded from the system") }

---- remote_backend::tests::s3_wire_follows_continuation_tokens stdout ----

thread 'remote_backend::tests::s3_wire_follows_continuation_tokens' (6485) panicked at src/remote_backend.rs:882:57:
called `Result::unwrap()` on an `Err` value: reqwest::Error { kind: Builder, source: General("No CA certificates were loaded from the system") }

---- remote_backend::tests::s3_wire_put_includes_an_integrity_checksum stdout ----

thread 'remote_backend::tests::s3_wire_put_includes_an_integrity_checksum' (6487) panicked at src/remote_backend.rs:882:57:
called `Result::unwrap()` on an `Err` value: reqwest::Error { kind: Builder, source: General("No CA certificates were loaded from the system") }

---- remote_backend::tests::s3_wire_rejects_a_truncated_page_without_a_continuation_token stdout ----

thread 'remote_backend::tests::s3_wire_rejects_a_truncated_page_without_a_continuation_token' (6488) panicked at src/remote_backend.rs:882:57:
called `Result::unwrap()` on an `Err` value: reqwest::Error { kind: Builder, source: General("No CA certificates were loaded from the system") }

---- remote_backend::tests::s3_wire_rejects_advertised_oversize_before_returning_body stdout ----

thread 'remote_backend::tests::s3_wire_rejects_advertised_oversize_before_returning_body' (6489) panicked at src/remote_backend.rs:882:57:
called `Result::unwrap()` on an `Err` value: reqwest::Error { kind: Builder, source: General("No CA certificates were loaded from the system") }

---- remote_backend::tests::s3_wire_uses_path_style_and_maps_bare_404_to_missing stdout ----

thread 'remote_backend::tests::s3_wire_uses_path_style_and_maps_bare_404_to_missing' (6490) panicked at src/remote_backend.rs:882:57:
called `Result::unwrap()` on an `Err` value: reqwest::Error { kind: Builder, source: General("No CA certificates were loaded from the system") }


failures:
    planner_client::tests::test_resolve_prefetch_plan_with_config
    planner_client::tests::test_resolve_prefetch_plan_with_config_errors_on_bad_status
    planner_client::tests::test_resolve_prefetch_plan_with_do_nothing_disposition
    remote_backend::tests::get_never_returns_a_body_shorter_than_content_length
    remote_backend::tests::s3_operator_builds_with_profile_and_custom_endpoint
    remote_backend::tests::s3_wire_does_not_treat_no_such_bucket_as_a_cache_miss
    remote_backend::tests::s3_wire_follows_continuation_tokens
    remote_backend::tests::s3_wire_put_includes_an_integrity_checksum
    remote_backend::tests::s3_wire_rejects_a_truncated_page_without_a_continuation_token
    remote_backend::tests::s3_wire_rejects_advertised_oversize_before_returning_body
    remote_backend::tests::s3_wire_uses_path_style_and_maps_bare_404_to_missing

test result: FAILED. 1461 passed; 11 failed; 0 ignored; 0 measured; 0 filtered out; finished in 9.18s

error: test failed, to rerun pass `--bin kache`


```
