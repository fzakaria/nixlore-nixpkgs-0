From: "acrobertson" <acrobertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ast-grep
Date: Tue, 10 Mar 2026 01:45:52 +0000
Message-ID: <498420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498420
X-GitHub-Login: acrobertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. `nix run nixpkgs#ast-grep help`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure

### Link to Hydra build job

https://hydra.nixos.org/build/323311772

### Relevant log output

```console
Running tests/scan_test.rs (target/aarch64-apple-darwin/release/deps/scan_test-b4c2bb4deb81bfc3)

running 28 tests
test test_scan_inline_rules_no_id ... ok
test test_max_diagnostics_shown_stdin ... ok
test test_scan_invalid_rule_id ... FAILED
test test_scan_multi_rule_file_auto_numbered_ids ... ok
test test_scan_explicit_id_not_overwritten ... ok
test test_max_diagnostics_shown_single_file ... ok
test test_scan_multi_rule_file_mixed_ids ... ok
test test_scan_multi_rule_file_with_explicit_ids ... ok
test test_scan_duplicate_default_ids ... ok
test test_label ... ok
test test_scan_rule_id_defaults_to_filename ... ok
test test_sg_scan_inline_rules ... ok
test test_sg_scan_py_empty_text ... ok
test test_file ... ok
test test_scan_unused_suppression ... ok
test test_max_diagnostics_shown ... ok
test test_scan_unused_suppression_off ... ok
test test_sg_scan_html ... ok
test test_sg_scan_multiple_rules_in_one_file ... ok
test test_status_code_success_with_no_match ... ok
test test_sg_rule_off ... ok
test test_sg_scan_sarif_with_fixes ... ok
test test_sg_scan_sarif_output ... ok
test test_severity_override ... ok
test test_yaml_sgconfig_extension ... ok
test test_sg_scan ... ok
test test_transform_indent ... ok
test test_unused_suppression_only_in_scan ... ok

failures:

---- test_scan_invalid_rule_id stdout ----
Error: Illegal byte sequence (os error 92)


failures:
    test_scan_invalid_rule_id

test result: FAILED. 27 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.29s
```

### Additional context

> [!NOTE]
> My initial description said there was no hydra build failure, but that was incorrect. A contributor commented with the failure, and I updated the description to include it.

I'm on `nix-darwin`. I believe this is a darwin-only issue.

My current home manager configuration is failing to build due to the `ast-grep` build failure. I believe a few neovim plugins, like `grug-far` depend on it.

Looks like `ast-grep` was updated a few days ago. (#495838)

I'm not directly familiar with this package, but I did some digging, and I _think_ that a fix has already been committed.

The failing test was [introduced three weeks ago](https://github.com/ast-grep/ast-grep/commit/3ae01aec99fa72df901ee703bfc8ae292976b0f5#diff-ec7834c28040ae4bd0b6c9771b58c2d680852fc5bd6b22dc7476e9dc66c9ac7f) and was enabled for all Unix systems. It was released in v0.41.0, which was pulled into `nixpkgs` in the PR linked above.

Yesterday, a [fix was made to only run the test on Linux](https://github.com/ast-grep/ast-grep/commit/22e4e52544e5acdeedb285f1ae1153fea88ddfe1).

So my guess is that when they cut a release with that fix and it's then pulled into nixpkgs, this build will start working again. So this isn't technically a nix issue. But I'm not sure when they plan to release it, and while I'm happy to wait patiently for this to resolve itself, I figured it would be worth filing this issue to flag for this package's maintainers that the darwin build is currently failing and let others who hit this issue know what's going on. Please let me know if that's not the appropriate way to report this.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.1.0, macOS 26.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/w2jcgb8c6yph72nsksa6zmc8qdna8ys4-source`


### Notify maintainers

@xiaoxiangmoe @astratagem @Lord-Valen @cafkafk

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
GitHub: https://github.com/NixOS/nixpkgs/issues/498420
