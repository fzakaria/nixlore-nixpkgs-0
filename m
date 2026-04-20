From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: deno
Date: Mon, 20 Apr 2026 22:56:50 +0000
Message-ID: <511900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511900
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

try building deno on the latest nixpkgs

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/326614946

### Relevant log output

```console
test runtime::tests::snapshot::es_snapshot_without_runtime_module_loader ... ok
test runtime::tests::snapshot::snapshot_with_additional_extensions ... ok
test runtime::tests::snapshot::test_from_snapshot ... ok
test runtime::tests::snapshot::es_snapshot ... ok
test runtime::tests::snapshot::test_snapshot_callbacks ... ok
error: test failed, to rerun pass `-p deno_core --lib`

Caused by:
  process didn't exit successfully: `/build/source/target/aarch64-unknown-linux-gnu/release/deps/deno_core-b6d6577b311291d8 '--skip=check::ts_no_recheck_on_redirect' '--skip=js_unit_tests::quic_test' '--skip=js_unit_tests::net_test' '--skip=node_unit_tests::http_test' '--skip=node_unit_tests::http2_test' '--skip=node_unit_tests::net_test' '--skip=node_unit_tests::tls_test' '--skip=npm::lock_file_lock_write' '--skip=js_unit_tests::webgpu_test' '--skip=js_unit_tests::jupyter_test' '--skip=specs::permission::proc_self_fd' '--skip=init::init_subcommand_serve' '--skip=serve::deno_serve_parallel' '--skip=js_unit_tests::stat_test' '--skip=repl::pty_complete_imports' '--skip=repl::pty_complete_expression' '--skip=repl::pty_complete_imports_no_panic_empty_specifier' '--skip=js_unit_tests::serve_test' '--skip=js_unit_tests::fetch_test' '--skip=upgrade::upgrade_prompt' '--skip=upgrade::upgrade_invalid_lockfile' '--skip=node_unit_tests::process_test' --skip=sqlite_extension_test '--skip=tests::test_rebuild_async_stubs' '--skip=external::tests::test_external_deref_after_take' '--skip=tests::test_userspace_resolver'` (signal: 11, SIGSEGV: invalid memory reference)
```

### Additional context

I can't actually build this on my machine (not enough memory)

most likely not related to https://github.com/NixOS/nixpkgs/pull/506893 as I got to the tests, so there's no compilation errors

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.19.11, NixOS, 26.05 (Yarara), 26.05.20260414.4bd9165`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - nixpkgs: `/nix/store/m9k87k3yi7z8mmrnvnyajqc28i0mqgg2-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/511900
