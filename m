From: "mnixry" <mnixry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: xcp.aarch64-darwin
Date: Thu, 05 Nov 2026 07:11:06 +0000
Message-ID: <583491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583491
X-GitHub-Login: mnixry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

```
nix run 'github:NixOS/nixpkgs/nixpkgs-unstable#xcp'
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/351937981

### Relevant log output

```console
running 53 tests
test basic_help ... ok
test copy_all_dirs::test_case_1_test_with_parallel_file_driver ... ok
test copy_all_dirs_rel::test_case_1_test_with_parallel_file_driver ... ok
test copy_dirs_backup::test_case_1_test_with_parallel_file_driver ... ok
test copy_dirs_files::test_case_1_test_with_parallel_file_driver ... ok
test copy_dirs_overwrites::test_case_1_test_with_parallel_file_driver ... ok
test copy_dirs_overwrites_no_target_dir ... ok
test copy_empty_dir::test_case_1_test_with_parallel_file_driver ... ok
test copy_generated_tree::test_case_1_test_with_parallel_file_driver ... ignored, Stress test
test copy_pattern_no_glob::test_case_1_test_with_parallel_file_driver ... ok
test copy_target_directory::test_case_1_test_with_parallel_file_driver ... ok
test copy_with_glob::test_case_1_test_with_parallel_file_driver ... ok
test dest_file_exists::test_case_1_test_with_parallel_file_driver ... ok
test dest_file_exists_noclobber::test_case_1_test_with_parallel_file_driver ... ok
test dest_file_exists_not_writable::test_case_1_test_with_parallel_file_driver ... ignored, No FS support
test dest_file_exists_overwrites::test_case_1_test_with_parallel_file_driver ... ok
test dest_file_in_dir_exists::test_case_1_test_with_parallel_file_driver ... ok
test dir_copy_containing_symlinks::test_case_1_test_with_parallel_file_driver ... ok
test dir_copy_deref_symlinks::test_case_1_test_with_parallel_file_driver ... ok
test dir_copy_to_nonexistent_is_rename::test_case_1_test_with_parallel_file_driver ... ok
test dir_copy_with_hidden_dir::test_case_1_test_with_parallel_file_driver ... ok
test dir_overwrite_with_noclobber::test_case_1_test_with_parallel_file_driver ... ok
test dir_with_gitignore::test_case_1_test_with_parallel_file_driver ... ok
test directory_to_a_file::test_case_1_test_with_parallel_file_driver ... ok
test file_copy::test_case_1_test_with_parallel_file_driver ... ok
test file_copy_multiple::test_case_1_test_with_parallel_file_driver ... ok
test file_copy_no_perms::test_case_1_test_with_parallel_file_driver ... ignored, No FS support
test file_copy_no_timestamps::test_case_1_test_with_parallel_file_driver ... ok
test file_copy_ownership::test_case_1_test_with_parallel_file_driver ... ignored, Not root, skipping
test file_copy_perms::test_case_1_test_with_parallel_file_driver ... ignored, No FS support
test file_copy_reflink_auto::test_case_1_test_with_parallel_file_driver ... ok
test file_copy_reflink_never::test_case_1_test_with_parallel_file_driver ... ok
test file_copy_rel::test_case_1_test_with_parallel_file_driver ... ok
test file_copy_timestamps::test_case_1_test_with_parallel_file_driver ... ok
test glob_pattern_error::test_case_1_test_with_parallel_file_driver ... ok
test mix_noclobber_force::test_case_1_test_with_parallel_file_driver ... ok
test multiple_files_to_a_file::test_case_1_test_with_parallel_file_driver ... ok
test no_args ... ok
test same_file_no_overwrite::test_case_1_test_with_parallel_file_driver ... ok
test source_broken_symlink::test_case_1_test_with_parallel_file_driver ... ok
test source_dir_same_as_dest_stub::test_case_1_test_with_parallel_file_driver ... ok
test source_file_same_as_dest_stub::test_case_1_test_with_parallel_file_driver ... ok
test source_missing::test_case_1_test_with_parallel_file_driver ... ok
test source_missing_globbed::test_case_1_test_with_parallel_file_driver ... ok
test source_same_as_dest::test_case_1_test_with_parallel_file_driver ... ok
test source_symlink::test_case_1_test_with_parallel_file_driver ... ok
test source_symlink_deref::test_case_1_test_with_parallel_file_driver ... ok
test test_deep_symlinks::test_case_1_test_with_parallel_file_driver ... ok
test test_nested_symlinks::test_case_1_test_with_parallel_file_driver ... ok
test test_socket_file::test_case_1_test_with_parallel_file_driver ... FAILED
test test_sockets_dir::test_case_1_test_with_parallel_file_driver ... FAILED
test unreadable_file_error::test_case_1_test_with_parallel_file_driver ... ignored, No FS support
test util::test_hasher ... ok

failures:

---- test_socket_file::test_case_1_test_with_parallel_file_driver stdout ----
STDOUT: 04:05:01 [WARN] Socket copy not supported by this OS: /nix/var/nix/builds/nix-54039-3043723691/source/target/.tmpkK8voq/from.sock

STDERR: 

thread 'test_socket_file::test_case_1_test_with_parallel_file_driver' (63199484) panicked at tests/common.rs:1214:5:
assertion failed: to.exists()
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- test_sockets_dir::test_case_1_test_with_parallel_file_driver stdout ----
STDOUT: 04:05:01 [WARN] Socket copy not supported by this OS: /nix/var/nix/builds/nix-54039-3043723691/source/target/.tmpbduBVN/fromdir/from.sock

STDERR: 

thread 'test_sockets_dir::test_case_1_test_with_parallel_file_driver' (63199492) panicked at tests/common.rs:1243:5:
assertion failed: to.exists()


failures:
    test_socket_file::test_case_1_test_with_parallel_file_driver
    test_sockets_dir::test_case_1_test_with_parallel_file_driver

test result: FAILED. 45 passed; 2 failed; 6 ignored; 0 measured; 0 filtered out; finished in 0.96s

error: test failed, to rerun pass `-p xcp --test common`
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.6.0, macOS 26.7.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/b2qy42pzwzyj0l0ha6q7p91w862793gf-source`

### Notify maintainers

:(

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
GitHub: https://github.com/NixOS/nixpkgs/issues/583491
