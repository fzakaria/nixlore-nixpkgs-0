From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] worktrunk: 0.80.0 -> 0.81.0
Date: Sat, 31 Oct 2026 15:41:47 +0000
Message-ID: <581087.c6545544975@nixpkgs.nixlore.dev>
In-Reply-To: <581087@nixpkgs.nixlore.dev>
References: <581087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581087#issuecomment-6545544975
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#581087](https://github.com/NixOS/nixpkgs/pull/581087)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 581087`
Commit: [`a9f1fccf5e99314fb30a98f4cd69e73fe7c1f2fb`](https://github.com/NixOS/nixpkgs/commit/a9f1fccf5e99314fb30a98f4cd69e73fe7c1f2fb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a9f1fccf5e99314fb30a98f4cd69e73fe7c1f2fb..pull/581087/head))
Merge: [`1b48c530a60624a6c6729496b690080c46ef60ef`](https://github.com/NixOS/nixpkgs/commit/1b48c530a60624a6c6729496b690080c46ef60ef)

Logs: https://github.com/DuskyElf/nixpkgs-review-gha/actions/runs/41162514892

---
### `x86_64-linux`

  :x: 1 package failed to build:

- worktrunk

---

Error logs: `x86_64-linux`

worktrunk
<pre>test tests::renders_command_error_with_one_context ... ok
test tests::renders_command_error_without_context ... ok
test output::handlers::tests::background_removal_preserves_native_path_arguments ... FAILED
test output::handlers::tests::detached_fallback_schedules_removal_after_branch_preparation_error ... ok
test commands::picker::tests::test_header_flash_set_then_self_clears ... ok

failures:

---- output::handlers::tests::background_removal_preserves_native_path_arguments stdout ----

thread &#x27;output::handlers::tests::background_removal_preserves_native_path_arguments&#x27; (17860) panicked at src/output/handlers.rs:2498:9:
assertion failed: worktrunk::git::staged_trash_entries(&amp;repo.wt_trash_dir()).is_empty()

failures:
    output::handlers::tests::background_removal_preserves_native_path_arguments

test result: FAILED. 1009 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 4.79s

error: test failed, to rerun pass `-p worktrunk --bin wt`</pre>

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- worktrunk

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- worktrunk

---

Error logs: `aarch64-darwin`

worktrunk
<pre>test utils::tests::test_write_atomically_creates_then_replaces ... ok
test utils::tests::test_write_new_atomically_creates_but_never_replaces ... ok
test testing::tests::test_standard_fixture_template_reproduces_pinned_shas ... ok
test shell_exec::tests::test_cmd_timeout_keeps_native_interrupt_with_pipe_holding_descendant ... ok

failures:

---- shell_exec::tests::test_parallel_commands_do_not_inherit_sibling_descriptors stdout ----

thread &#x27;shell_exec::tests::test_parallel_commands_do_not_inherit_sibling_descriptors&#x27; (101146) panicked at src/shell_exec.rs:2749:33:
called `Result::unwrap()` on an `Err` value: Custom { kind: PermissionDenied, error: SpawnError { program: &quot;/usr/bin/python3&quot;, cwd: None, source: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; } } }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    shell_exec::tests::test_parallel_commands_do_not_inherit_sibling_descriptors

test result: FAILED. 1588 passed; 1 failed; 0 ignored; 0 measured; 3 filtered out; finished in 20.88s

error: test failed, to rerun pass `-p worktrunk --lib`</pre>
