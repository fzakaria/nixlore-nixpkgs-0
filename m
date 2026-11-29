From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesh-llm: skip flaky tests
Date: Sun, 29 Nov 2026 07:28:10 +0000
Message-ID: <594791.c7252491134@nixpkgs.nixlore.dev>
In-Reply-To: <594791@nixpkgs.nixlore.dev>
References: <594791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594791#issuecomment-7252491134
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 594791 --tests`
Commit: `05f7734b089da951944778a2ceec6827ae2ee3d4`

---
### `x86_64-linux`

  ✅ 7 tests built:

- mesh-llm.tests.runtime-cuda
- mesh-llm.tests.client-ready
- mesh-llm.tests.serve
- mesh-llm.tests.runtime-vulkan
- mesh-llm.tests.runtime-discovery
- mesh-llm.tests.runtime-rocm
- mesh-llm.tests.nixos

  ✅ 1 package built:

- mesh-llm

---
### `aarch64-linux`

  ❌ 7 packages failed to build:

- mesh-llm.tests.runtime-discovery
- mesh-llm.tests.runtime-vulkan
- mesh-llm.tests.client-ready
- mesh-llm.tests.runtime-cuda
- mesh-llm
- mesh-llm.tests.serve
- mesh-llm.tests.nixos

---
### `aarch64-darwin`

  ❌ 3 packages failed to build:

- mesh-llm
- mesh-llm.tests.client-ready
- mesh-llm.tests.runtime-discovery

---

mesh-llm
<pre>test sdk::embedded_lifecycle_tests::stop_releases_quic_before_caller_blocking_pool_runs ... ok
test sdk::embedded_logging::tests::embedded_entrypoint_honors_disabled_logging_without_creating_files ... ok
test sdk::embedded_logging::tests::embedded_entrypoint_migrates_configured_logging_store ... ok
test sdk::embedded_logging::tests::validated_config_snapshot_is_stable_when_source_changes ... ok

failures:

---- api::tests::logs_api_routes::event_stream::logs_events_sends_semantic_replay_and_fans_out_live_updates stdout ----

thread &#x27;api::tests::logs_api_routes::event_stream::logs_events_sends_semantic_replay_and_fans_out_live_updates&#x27; (62668) panicked at mesh/crates/mesh-llm-host-runtime/src/api/tests/support.rs:897:14:
timed out waiting for response bytes: Elapsed(())
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    api::tests::logs_api_routes::event_stream::logs_events_sends_semantic_replay_and_fans_out_live_updates

test result: FAILED. 4653 passed; 1 failed; 31 ignored; 0 measured; 0 filtered out; finished in 48.15s

error: test failed, to rerun pass `-p mesh-llm-host-runtime --lib`</pre>

---

mesh-llm
<pre>test wiring_validation::tests::spec_default_false_produces_no_diagnostic_at_path ... ok
test wiring_validation::tests::spec_default_true_produces_no_diagnostic_at_path ... ok
test wiring_validation::tests::unset_fields_produce_no_diagnostics ... ok
test wiring_validation::tests::wired_fields_produce_no_manifest_diagnostics ... ok
test private_file::tests::replacing_a_private_file_never_leaves_it_missing_for_a_reader ... ok

failures:

---- private_file::acl_tests::macos::a_replaced_file_does_not_take_the_directory_inherited_acl_on_macos stdout ----

thread &#x27;private_file::acl_tests::macos::a_replaced_file_does_not_take_the_directory_inherited_acl_on_macos&#x27; (344652) panicked at mesh/crates/mesh-llm-config/src/private_file/acl_tests.rs:152:14:
called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: &quot;No such file or directory&quot; }

failures:
    private_file::acl_tests::macos::a_replaced_file_does_not_take_the_directory_inherited_acl_on_macos

test result: FAILED. 285 passed; 1 failed; 0 ignored; 0 measured; 1 filtered out; finished in 0.93s

error: test failed, to rerun pass `-p mesh-llm-config --lib`</pre>
