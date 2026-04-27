From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nono: 0.35.0 -> 0.43.1
Date: Mon, 27 Apr 2026 14:54:21 +0000
Message-ID: <511814.c4327984216@nixpkgs.nixlore.dev>
In-Reply-To: <511814@nixpkgs.nixlore.dev>
References: <511814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511814#issuecomment-4327984216
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511814`
Commit: [`9e5f2cecdfaadfccb2eeac708716e64e6742f4cc`](https://github.com/NixOS/nixpkgs/commit/9e5f2cecdfaadfccb2eeac708716e64e6742f4cc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9e5f2cecdfaadfccb2eeac708716e64e6742f4cc..pull/511814/head))
Merge: [`8d87a574cff1cac479f41d9caf9cac5318d5d56d`](https://github.com/NixOS/nixpkgs/commit/8d87a574cff1cac479f41d9caf9cac5318d5d56d)

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/25000539010

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nono

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nono

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- nono

---

Error logs: `x86_64-darwin`

nono
<pre>test update_check::tests::test_state_roundtrip ... ok
test update_check::tests::test_state_roundtrip_no_cached ... ok
test update_check::tests::test_update_info_deserialize ... ok
test trust_scan::tests::multi_subject_untrusted_publisher_blocks ... ok

failures:

---- policy::tests::test_all_groups_no_deny_within_allow_overlap stdout ----

thread &#x27;policy::tests::test_all_groups_no_deny_within_allow_overlap&#x27; (180458) panicked at crates/nono-cli/src/policy.rs:2345:17:
Deny-within-allow overlap on Linux: deny &#x27;/nix/build/nix-21465-2823228598/.home/.password-store&#x27; (group: deny_keychains_linux) is under or equal to allowed &#x27;/nix/build/nix-21465-2823228598&#x27; (group: system_write_linux). Landlock cannot enforce this. Narrow the allow path or move the deny into a separate explicit grant path.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    policy::tests::test_all_groups_no_deny_within_allow_overlap

test result: FAILED. 811 passed; 1 failed; 0 ignored; 0 measured; 8 filtered out; finished in 1.16s

error: test failed, to rerun pass `-p nono-cli --bin nono`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- nono

---

Error logs: `aarch64-darwin`

nono
<pre>test update_check::tests::test_state_roundtrip_no_cached ... ok
test update_check::tests::test_update_info_deserialize ... ok
test trust_scan::tests::multi_subject_untrusted_publisher_blocks ... ok
test pty_proxy::tests::write_all_fd_retries_after_would_block ... ok

failures:

---- policy::tests::test_all_groups_no_deny_within_allow_overlap stdout ----

thread &#x27;policy::tests::test_all_groups_no_deny_within_allow_overlap&#x27; (91853) panicked at crates/nono-cli/src/policy.rs:2345:17:
Deny-within-allow overlap on Linux: deny &#x27;/nix/build/nix-5904-2364653467/.home/.bash_history&#x27; (group: deny_shell_history) is under or equal to allowed &#x27;/nix/build/nix-5904-2364653467&#x27; (group: system_write_linux). Landlock cannot enforce this. Narrow the allow path or move the deny into a separate explicit grant path.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    policy::tests::test_all_groups_no_deny_within_allow_overlap

test result: FAILED. 811 passed; 1 failed; 0 ignored; 0 measured; 8 filtered out; finished in 0.35s

error: test failed, to rerun pass `-p nono-cli --bin nono`</pre>
