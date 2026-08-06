From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nono: 0.68.0 -> 0.71.0
Date: Thu, 06 Aug 2026 09:32:23 +0000
Message-ID: <549724.c5202870950@nixpkgs.nixlore.dev>
In-Reply-To: <549724@nixpkgs.nixlore.dev>
References: <549724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549724#issuecomment-5202870950
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 549724`
Commit: [`806eb017b6a7079f21be55305455e574f8f6e997`](https://github.com/NixOS/nixpkgs/commit/806eb017b6a7079f21be55305455e574f8f6e997) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/806eb017b6a7079f21be55305455e574f8f6e997..pull/549724/head))
Merge: [`a797bd6c8ea65fe73fd12cc83ff24a89961ea5d5`](https://github.com/NixOS/nixpkgs/commit/a797bd6c8ea65fe73fd12cc83ff24a89961ea5d5)

Triggered by @06kellyjac (9866621)
Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/31086984067/attempts/1

---
### `x86_64-linux`
:white_check_mark: 1 package built:

- nono

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- nono

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- nono
```
[4](https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/31086984067/job/92568700096#step:6:5366)
  nono> test wiring::tests::yaml_merge_is_idempotent ... ok
  nono> test wiring::tests::yaml_merge_preserves_sibling_keys_on_reverse ... ok
  nono> test wiring::tests::yaml_merge_rejects_custom_tags ... ok
  nono> test wiring::tests::yaml_merge_rejects_non_string_keys ... ok
  nono> test wiring::tests::yaml_reverse_collects_failures_instead_of_swallowing ... ok
  nono> test tool_sandbox::macos::tests::daemon_pid_lineage_negative_cache_expires_and_rechecks_helper ... ok
  nono> 
  nono> failures:
  nono> 
  nono> ---- tool_sandbox::macos::tests::daemon_pid_lineage_attributes_when_helper_names_the_daemon stdout ----
  nono> 
  nono> thread 'tool_sandbox::macos::tests::daemon_pid_lineage_attributes_when_helper_names_the_daemon' (155258) panicked at crates/nono-cli/src/tool-sandbox/platform/macos.rs:6362:14:
  nono> resolve /bin/echo: PathCanonicalization { path: "/bin/echo", source: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" } }
  nono> 
  nono> ---- tool_sandbox::macos::tests::daemon_pid_lineage_cache_prunes_dead_entries stdout ----
  nono> 
  nono> thread 'tool_sandbox::macos::tests::daemon_pid_lineage_cache_prunes_dead_entries' (155259) panicked at crates/nono-cli/src/tool-sandbox/platform/macos.rs:6652:14:
  nono> resolve /bin/echo: PathCanonicalization { path: "/bin/echo", source: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" } }
  nono> 
  nono> ---- tool_sandbox::macos::tests::daemon_pid_lineage_denies_when_helper_names_a_different_pid stdout ----
  nono> 
  nono> thread 'tool_sandbox::macos::tests::daemon_pid_lineage_denies_when_helper_names_a_different_pid' (155261) panicked at crates/nono-cli/src/tool-sandbox/platform/macos.rs:6379:14:
  nono> resolve /bin/echo: PathCanonicalization { path: "/bin/echo", source: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" } }
  nono> 
  nono> ---- tool_sandbox::macos::tests::run_daemon_pid_source_verify_mode_round_trips_candidate_pid stdout ----
  nono> 
  nono> thread 'tool_sandbox::macos::tests::run_daemon_pid_source_verify_mode_round_trips_candidate_pid' (155314) panicked at crates/nono-cli/src/tool-sandbox/platform/macos.rs:6566:9:
  nono> assertion `left == right` failed
  nono>   left: None
  nono>  right: Some(51305)
  nono> 
  nono> 
  nono> failures:
  nono>     tool_sandbox::macos::tests::daemon_pid_lineage_attributes_when_helper_names_the_daemon
  nono>     tool_sandbox::macos::tests::daemon_pid_lineage_cache_prunes_dead_entries
  nono>     tool_sandbox::macos::tests::daemon_pid_lineage_denies_when_helper_names_a_different_pid
  nono>     tool_sandbox::macos::tests::run_daemon_pid_source_verify_mode_round_trips_candidate_pid
  nono> 
  nono> test result: FAILED. 1776 passed; 4 failed; 1 ignored; 0 measured; 20 filtered out; finished in 3.06s
  nono> 
  nono> error: test failed, to rerun pass `-p nono-cli --bin nono`
  error: Cannot build '/nix/store/zsfkr7rm6j9r6lqwmqjnsrnaf2qg0xwc-nono-0.71.0.drv'.
         Reason: builder failed with exit code 101.
         Output paths:
           /nix/store/hybjgzif37zsvkg3np9w0wph7qsrkfmb-nono-0.71.0
         Last 25 log lines:
         > thread 'tool_sandbox::macos::tests::daemon_pid_lineage_cache_prunes_dead_entries' (155259) panicked at crates/nono-cli/src/tool-sandbox/platform/macos.rs:6652:14:
         > resolve /bin/echo: PathCanonicalization { path: "/bin/echo", source: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" } }
         >
         > ---- tool_sandbox::macos::tests::daemon_pid_lineage_denies_when_helper_names_a_different_pid stdout ----
         >
         > thread 'tool_sandbox::macos::tests::daemon_pid_lineage_denies_when_helper_names_a_different_pid' (155261) panicked at crates/nono-cli/src/tool-sandbox/platform/macos.rs:6379:14:
         > resolve /bin/echo: PathCanonicalization { path: "/bin/echo", source: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" } }
         >
         > ---- tool_sandbox::macos::tests::run_daemon_pid_source_verify_mode_round_trips_candidate_pid stdout ----
         >
         > thread 'tool_sandbox::macos::tests::run_daemon_pid_source_verify_mode_round_trips_candidate_pid' (155314) panicked at crates/nono-cli/src/tool-sandbox/platform/macos.rs:6566:9:
         > assertion `left == right` failed
         >   left: None
         >  right: Some(51305)
         >
         >
         > failures:
         >     tool_sandbox::macos::tests::daemon_pid_lineage_attributes_when_helper_names_the_daemon
         >     tool_sandbox::macos::tests::daemon_pid_lineage_cache_prunes_dead_entries
         >     tool_sandbox::macos::tests::daemon_pid_lineage_denies_when_helper_names_a_different_pid
         >     tool_sandbox::macos::tests::run_daemon_pid_source_verify_mode_round_trips_candidate_pid
         >
         > test result: FAILED. 1776 passed; 4 failed; 1 ignored; 0 measured; 20 filtered out; finished in 3.06s
         >
         > error: test failed, to rerun pass `-p nono-cli --bin nono`
         For full logs, run:
           nix log /nix/store/zsfkr7rm6j9r6lqwmqjnsrnaf2qg0xwc-nono-0.71.0.drv
  error: Cannot build '/nix/store/c97n8iichrfar9mn62pf7lwac9pbcv5s-review-shell.drv'.
         Reason: 1 dependency failed.
         Output paths:
           /nix/store/03ppp7scqf0nikypfq0zz5823zss7scj-review-shell
  1 package failed to build:
  nono
```
