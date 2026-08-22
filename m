From: "Curious-r" <Curious-r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-switch: 3.16.5 -> 3.20.0
Date: Sat, 22 Aug 2026 03:06:07 +0000
Message-ID: <555152.c5377528250@nixpkgs.nixlore.dev>
In-Reply-To: <555152@nixpkgs.nixlore.dev>
References: <555152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555152#issuecomment-5377528250
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
test services::webdav_auto_sync::tests::suppression_guard_enables_and_restores_state ... ok
test session_manager::providers::codex::tests::load_thread_titles_from_state_db_keeps_title_when_first_user_message_null ... ok
test session_manager::providers::codex::tests::load_thread_titles_prefers_state_db_explicit_title_over_session_index ... ok
test session_manager::providers::codex::tests::load_thread_titles_from_state_db_trims_and_filters_titles ... ok
test session_manager::providers::opencode::tests::delete_session_sqlite_rejects_foreign_db_path ... ok
test session_manager::providers::opencode::tests::load_messages_sqlite_reads_messages_and_parts ... ok
test session_manager::providers::opencode::tests::delete_session_sqlite_removes_session ... ok
test session_manager::providers::opencode::tests::scan_sessions_sqlite_reads_temp_database ... ok
test usage_script::tests::infinite_loop_usage_script_is_interrupted_before_blocking_the_backend ... ok

failures:

---- commands::misc::tests::anchored_upgrade::npm_anchor_supplies_sibling_node_to_env_shebang stdout ----

thread 'commands::misc::tests::anchored_upgrade::npm_anchor_supplies_sibling_node_to_env_shebang' (37125) panicked at src/commands/misc.rs:5930:18:
anchored npm command should start: Os { code: 2, kind: NotFound, message: "No such file or directory" }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- commands::misc::tests::probe_version_command_captures_healthy_tool_output stdout ----

thread 'commands::misc::tests::probe_version_command_captures_healthy_tool_output' (37172) panicked at src/commands/misc.rs:4625:14:
probe of /bin/echo should succeed: "No such file or directory (os error 2)"


failures:
    commands::misc::tests::anchored_upgrade::npm_anchor_supplies_sibling_node_to_env_shebang
    commands::misc::tests::probe_version_command_captures_healthy_tool_output

test result: FAILED. 2665 passed; 2 failed; 5 ignored; 0 measured; 0 filtered out; finished in 15.32s

error: test failed, to rerun pass `--lib`
error: builder for '/nix/store/nz8bxc5w13m3bcj5kjw9g44a8627q6n1-cc-switch-3.20.0.drv' failed with exit code 101;
       last 25 log lines:
       > test session_manager::providers::opencode::tests::delete_session_sqlite_removes_session ... ok
       > test session_manager::providers::opencode::tests::scan_sessions_sqlite_reads_temp_database ... ok
       > test usage_script::tests::infinite_loop_usage_script_is_interrupted_before_blocking_the_backend ... ok
       >
       > failures:
       >
       > ---- commands::misc::tests::anchored_upgrade::npm_anchor_supplies_sibling_node_to_env_shebang stdout ----
       >
       > thread 'commands::misc::tests::anchored_upgrade::npm_anchor_supplies_sibling_node_to_env_shebang' (37125) panicked at src/commands/misc.rs:5930:18:
       > anchored npm command should start: Os { code: 2, kind: NotFound, message: "No such file or directory" }
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       >
       > ---- commands::misc::tests::probe_version_command_captures_healthy_tool_output stdout ----
       >
       > thread 'commands::misc::tests::probe_version_command_captures_healthy_tool_output' (37172) panicked at src/commands/misc.rs:4625:14:
       > probe of /bin/echo should succeed: "No such file or directory (os error 2)"
       >
       >
       > failures:
       >     commands::misc::tests::anchored_upgrade::npm_anchor_supplies_sibling_node_to_env_shebang
       >     commands::misc::tests::probe_version_command_captures_healthy_tool_output
       >
       > test result: FAILED. 2665 passed; 2 failed; 5 ignored; 0 measured; 0 filtered out; finished in 15.32s
       >
       > error: test failed, to rerun pass `--lib`
       For full logs, run:
          nix log /nix/store/nz8bxc5w13m3bcj5kjw9g44a8627q6n1-cc-switch-3.20.0.drv
```

It looks like the upstream project has added new tests that make hardcoded assumptions about the environment. We should probably either patch those tests or simply disable the test suite/checks.
