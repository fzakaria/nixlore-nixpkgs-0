From: "hesprs" <hesprs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: handy: fails to build on `aarch64-darwin` when sandbox is emabled or relaxed
Date: Sun, 13 Sep 2026 01:37:18 +0000
Message-ID: <562736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562736
X-GitHub-Login: hesprs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

#556911 regression: with Nix build sandbox, 0.9.1 builds on Darwin, 0.9.6 doesn't.

### Steps to reproduce

1. Have a Darwin machine, for example macOS.
2. Build `handy` on it with sandbox enabled or relaxed.
3. It fails to build.

### Expected behaviour

It builds successfully.

### Screenshots

_No response_

### Relevant log output

```console
failures:

---- llm_client::tests::decode_error_does_not_echo_response_values stdout ----
thread 'llm_client::tests::decode_error_does_not_echo_response_values' (998882) panicked at src/llm_client.rs:582:75:
called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
---- llm_client::tests::raw_error_url_is_not_reintroduced_without_a_source stdout ----
thread 'llm_client::tests::raw_error_url_is_not_reintroduced_without_a_source' (998890) panicked at src/llm_client.rs:582:75:
called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
---- managers::model::download::tests::http_416_with_hash_finalizes_complete_partial stdout ----
thread 'managers::model::download::tests::http_416_with_hash_finalizes_complete_partial' (998905) panicked at src/managers/model/download/tests.rs:120:59:
called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
---- managers::model::download::tests::http_416_short_of_expected_size_clears_partial stdout ----
thread 'managers::model::download::tests::http_416_short_of_expected_size_clears_partial' (998904) panicked at src/managers/model/download/tests.rs:120:59:
called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
---- managers::model::download::tests::http_416_with_wrong_hash_clears_partial stdout ----
thread 'managers::model::download::tests::http_416_with_wrong_hash_clears_partial' (998906) panicked at src/managers/model/download/tests.rs:120:59:
called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
---- managers::model::download::tests::http_416_without_trust_signals_clears_partial stdout ----
thread 'managers::model::download::tests::http_416_without_trust_signals_clears_partial' (998907) panicked at src/managers/model/download/tests.rs:120:59:
called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
---- managers::model::download::tests::http_body_exceeding_expected_size_aborts_and_clears stdout ----
thread 'managers::model::download::tests::http_body_exceeding_expected_size_aborts_and_clears' (998908) panicked at src/managers/model/download/tests.rs:120:59:
called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
---- managers::model::download::tests::http_cancel_during_stalled_body_keeps_partial stdout ----
thread 'managers::model::download::tests::http_cancel_during_stalled_body_keeps_partial' (998909) panicked at src/managers/model/download/tests.rs:543:59:
called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
---- managers::model::download::tests::http_cancel_while_awaiting_headers stdout ----
thread 'managers::model::download::tests::http_cancel_while_awaiting_headers' (998910) panicked at src/managers/model/download/tests.rs:506:59:
called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
---- managers::model::download::tests::http_conflicting_content_length_rejected_before_writing stdout ----
thread 'managers::model::download::tests::http_conflicting_content_length_rejected_before_writing' (998911) panicked at src/managers/model/download/tests.rs:120:59:
called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
---- managers::model::download::tests::http_fresh_download_completes_and_verifies stdout ----
thread 'managers::model::download::tests::http_fresh_download_completes_and_verifies' (998912) panicked at src/managers/model/download/tests.rs:120:59:
called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
---- managers::model::download::tests::http_oversized_partial_restarts_clean stdout ----
thread 'managers::model::download::tests::http_oversized_partial_restarts_clean' (998914) panicked at src/managers/model/download/tests.rs:120:59:
called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
---- managers::model::download::tests::http_range_ignored_200_restarts_from_zero stdout ----
thread 'managers::model::download::tests::http_range_ignored_200_restarts_from_zero' (998916) panicked at src/managers/model/download/tests.rs:120:59:
called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
---- managers::model::download::tests::http_resume_appends_with_valid_content_range stdout ----
thread 'managers::model::download::tests::http_resume_appends_with_valid_content_range' (998917) panicked at src/managers/model/download/tests.rs:120:59:
called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
---- managers::model::download::tests::http_wrong_content_range_discards_partial stdout ----
thread 'managers::model::download::tests::http_wrong_content_range_discards_partial' (998918) panicked at src/managers/model/download/tests.rs:120:59:
called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
---- managers::model::download::tests::http_wrong_hash_after_download_clears_partial stdout ----
thread 'managers::model::download::tests::http_wrong_hash_after_download_clears_partial' (998919) panicked at src/managers/model/download/tests.rs:120:59:
called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
failures:
    llm_client::tests::decode_error_does_not_echo_response_values
    llm_client::tests::raw_error_url_is_not_reintroduced_without_a_source
    managers::model::download::tests::http_416_short_of_expected_size_clears_partial
    managers::model::download::tests::http_416_with_hash_finalizes_complete_partial
    managers::model::download::tests::http_416_with_wrong_hash_clears_partial
    managers::model::download::tests::http_416_without_trust_signals_clears_partial
    managers::model::download::tests::http_body_exceeding_expected_size_aborts_and_clears
    managers::model::download::tests::http_cancel_during_stalled_body_keeps_partial
    managers::model::download::tests::http_cancel_while_awaiting_headers
    managers::model::download::tests::http_conflicting_content_length_rejected_before_writing
    managers::model::download::tests::http_fresh_download_completes_and_verifies
    managers::model::download::tests::http_oversized_partial_restarts_clean
    managers::model::download::tests::http_range_ignored_200_restarts_from_zero
    managers::model::download::tests::http_resume_appends_with_valid_content_range
    managers::model::download::tests::http_wrong_content_range_discards_partial
    managers::model::download::tests::http_wrong_hash_after_download_clears_partial

test result: FAILED. 192 passed; 16 failed; 0 ignored; 0 measured; 2 filtered out; finished in 0.21s
error: test failed, to rerun pass `--lib`
error: Cannot build '/nix/store/nhpp8ssifgx0fq6f4igbcylsli3wb39v-handy-0.9.6.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/ryyx6wsf1v4pqsbqr405y2arykxhg0g1-handy-0.9.6
```

### Additional context

#556911 introduced new tests that require localhost to pass. Darwin nix sandbox blocks binding localhost sockets, which causes those tests to fail.

### System metadata

I'm not using a Darwin machine. I encountered build failure when running `nixpkgs-review` in https://github.com/pbek/nixpkgs-review-gha/actions/runs/34693401907/attempts/1. I think this error is clear enough that do not require extensive system metadata to debug.

### Notify maintainers

@faukah @philocalyst
And @sharno who introduced #556911.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/562736
