From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: dix
Date: Mon, 08 Jun 2026 14:10:01 +0000
Message-ID: <529537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529537
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

```console
$ nix-shell \
  --include nixpkgs=https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz \
  --packages dix \
  --run "dix --version"
...
error: test failed, to rerun pass `-p dix --lib`
error: Cannot build '/nix/store/gxai56z8qkvhwsy4ycr00qribch25v44-dix-2.0.0.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/834bapvpgyjrmnc885qinyfyjkg1yqp0-dix-2.0.0
       Last 25 log lines:
       > ---- store::test_utils::tests::test_deep_chain stdout ----
       >
       > thread 'store::test_utils::tests::test_deep_chain' (4476661) panicked at crates/dix/src/store/test_utils.rs:517:47:
       > called `Result::unwrap()` on an `Err` value: path /private/tmp/.tmpNx3OcZ/nix/store/00000000000000000000000000000000-deep-0 must start with /nix/store or /tmp/
       >
       > Location:
       >     crates/dix/src/lib.rs:51:7
       >
       >
       > failures:
       >     store::test_utils::tests::test_circular_dependencies
       >     store::test_utils::tests::test_db_query_closure_path_info
       >     store::test_utils::tests::test_db_query_closure_size
       >     store::test_utils::tests::test_db_query_dependents
       >     store::test_utils::tests::test_db_query_system_derivations
       >     store::test_utils::tests::test_deep_chain
       >     store::test_utils::tests::test_self_referential_path
       >     store::test_utils::tests::test_wide_tree
       >     tests::test_path_to_canonical_string_basic
       >     tests::test_path_to_canonical_string_invalid_unicode
       >     tests::test_path_to_canonical_string_with_symlink
       >
       > test result: FAILED(B. 35 passed; 11 failed; 0 ignored; 0 measured; 4 filtered out; finished in 0.80s
       >
       > error: test failed, to rerun pass `-p dix --lib`
       For full logs, run:
         nix log /nix/store/gxai56z8qkvhwsy4ycr00qribch25v44-dix-2.0.0.drv
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/331053192

### Relevant log output

```console
dix> error: test failed, to rerun pass `-p dix --lib`
error: Cannot build '/nix/store/gxai56z8qkvhwsy4ycr00qribch25v44-dix-2.0.0.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/834bapvpgyjrmnc885qinyfyjkg1yqp0-dix-2.0.0
       Last 25 log lines:
       > ---- store::test_utils::tests::test_wide_tree stdout ----
       >
       > thread 'store::test_utils::tests::test_wide_tree' (4325618) panicked at crates/dix/src/store/test_utils.rs:501:47:
       > called `Result::unwrap()` on an `Err` value: path /private/tmp/.tmpbUIVml/nix/store/00000000000000000000000000000000-wide-child-0 must start with /nix/store or /tmp/
       >
       > Location:
       >     crates/dix/src/lib.rs:51:7
       >
       >
       > failures:
       >     store::test_utils::tests::test_circular_dependencies
       >     store::test_utils::tests::test_db_query_closure_path_info
       >     store::test_utils::tests::test_db_query_closure_size
       >     store::test_utils::tests::test_db_query_dependents
       >     store::test_utils::tests::test_db_query_system_derivations
       >     store::test_utils::tests::test_deep_chain
       >     store::test_utils::tests::test_self_referential_path
       >     store::test_utils::tests::test_wide_tree
       >     tests::test_path_to_canonical_string_basic
       >     tests::test_path_to_canonical_string_invalid_unicode
       >     tests::test_path_to_canonical_string_with_symlink
       >
       > test result: FAILED(B. 35 passed; 11 failed; 0 ignored; 0 measured; 4 filtered out; finished in 0.81s
       >
       > error: test failed, to rerun pass `-p dix --lib`
       For full logs, run:
         nix log /nix/store/gxai56z8qkvhwsy4ycr00qribch25v44-dix-2.0.0.drv
building '/nix/store/qzcc8rmrppbgd9vs9gqhd8g9qdrb0ah4-aks-mcp-server-0.0.18.drv'...
error: Cannot build '/nix/store/g1a86pvk95a9ybq4wyrafs6g6siw4swj-system-applications.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/r92zqyxyv3007bdikg3w5ii25wxz2hr6-system-applications
error: Cannot build '/nix/store/ga8aykvf3zxnvzr5nfh4na3ck3qx0nlx-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/znmc75priz5a8db45ph74jhj0axm03d0-system-path
error: Build failed due to failed dependency
error: Build failed due to failed dependency
error: Cannot build '/nix/store/w86qbm364i5lwn47mg2svydrnmbdzslb-darwin-system-26.11.6a77112.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/94ji84gz14vmgqy6ccjnxf37xn7kcbrd-darwin-system-26.11.6a77112
error: Cannot build '/nix/store/3yy682v8410j3d06pk23qdwvixslh709-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/8jnn1r775qjjzqgmimqih5vpn5p9ppcd-etc
```

### Additional context

_No response_

### System metadata

```console
$ nix-shell --packages nix-info --run "nix-info --markdown"

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.15.1) 2.33.0`
 - nixpkgs: `/nix/store/577kjzff3nrdfarj3jdk6haznqscss02-source`
```

```console
$ nix shell nixpkgs#nix-info --command nix-info --markdown
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5.1`

 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.15.1) 2.33.0`
 - nixpkgs: `/nix/store/577kjzff3nrdfarj3jdk6haznqscss02-source`
```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/529537
