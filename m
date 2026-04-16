From: "salty-flower" <salty-flower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nushell
Date: Thu, 16 Apr 2026 05:59:10 +0000
Message-ID: <510488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510488
X-GitHub-Login: salty-flower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. On `aarch64-darwin` (`Darwin 25.4.0, macOS 26.4`) with `nix-env (Nix) 2.31.4`, evaluate a flake pinned to nixpkgs rev `4bd9165a9165d7b5e33ae57f3eecbcb28fb231c9` from `nixos-unstable`.
2. Run `sudo darwin-rebuild switch --flake .#macos-default`.
3. The first failing derivation is `nushell-0.112.1.drv`.
4. The failure occurs in `checkPhase` during `cargo test` on Darwin, with these two tests failing in the serial test group:
   - `shell::environment::env::env_shlvl_in_repl`
   - `shell::environment::env::env_shlvl_in_exec_repl`
5. I also confirmed that a Darwin-only local override which skips only those two tests allows `nushell` to finish its remaining test suite successfully (`1784 passed; 0 failed; 25 ignored`) and allows the top-level Darwin system build to continue.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Relevant log output

```console
failures:

---- serial - shell::environment::env::env_shlvl_in_repl stdout ----
=== stderr
Error:   × I/O error: Operation not permitted (os error 1)



thread 'main' (1) panicked at tests/shell/environment/env.rs:261:5:
assertion failed: actual.out.ends_with("SHLVL:6")

---- serial - shell::environment::env::env_shlvl_in_exec_repl stdout ----
=== stderr
Error:   × I/O error: Operation not permitted (os error 1)



thread 'main' (1) panicked at tests/shell/environment/env.rs:272:5:
assertion failed: actual.out.ends_with("SHLVL:30")


failures:
    serial: shell::environment::env::env_shlvl_in_repl
    serial: shell::environment::env::env_shlvl_in_exec_repl

test result: FAILED. 1784 passed; 2 failed; 25 ignored; 0 filtered out; across 4 groups, finished in 116.44s

error: test failed, to rerun pass `--test tests`

Caused by:
  process didn't exit successfully: `/nix/var/nix/builds/nix-55051-839401321/source/target/debug/deps/tests-4c9e9356766a35c0 --test-threads=10 '--skip=repl::test_config_path::test_default_config_path' '--skip=repl::test_config_path::test_xdg_config_bad' '--skip=repl::test_config_path::test_xdg_config_empty' '--skip=plugins::config::some' '--skip=plugins::stress_internals::test_exit_early_local_socket' '--skip=plugins::stress_internals::test_failing_local_socket_fallback' '--skip=plugins::stress_internals::test_local_socket' '--skip=shell::environment::env::path_is_a_list_in_repl'` (exit status: 1)
```

### Additional context

- This looks related to the earlier Darwin sandbox permission failure tracked in `#485915` and worked around in `#486297`, but it is not the same test. That earlier fix skipped `shell::environment::env::path_is_a_list_in_repl` on Darwin.
- The two tests above were later re-enabled upstream in `nushell/nushell#17803`.
- I did not find an existing nixpkgs issue for the exact `env_shlvl_in_repl` / `env_shlvl_in_exec_repl` Darwin failure.
- Hydra's current unstable job lane for `aarch64-darwin.nushell` appears to have a latest successful build, so I am not claiming CI is currently red for the moving target `unstable` jobset. The local failure above is against nixpkgs rev `4bd9165a9165d7b5e33ae57f3eecbcb28fb231c9`.
- Report prepared by Codex (`gpt-5.4`, reasoning effort `xhigh`) from a local reproduction on 2026-04-16, and filed through the authenticated GitHub account `@salty-flower`.

### System metadata

```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.4.0, macOS 26.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.4`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/anvdcc2arw7kqrvwnidvhw6ypkkvws68-source`
```

### Notify maintainers

@JohnTitor @JoaquinTrinanes @ryan4yin

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a duplicate of an existing issue.
- [x] I assert that I have read the NixOS Code of Conduct and agree to abide by it.

### Is this issue important to you?

Add a :+1: reaction to issues you find important.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/510488
