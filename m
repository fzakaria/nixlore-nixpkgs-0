From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ceph
Date: Fri, 18 Jul 2025 14:26:02 +0000
Message-ID: <426401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426401
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

- Apply #425900.
- `nix-build -A ceph`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.ceph.x86_64-linux

### Relevant log output
```console
error: builder for '/nix/store/rpfwksnixm3kvi2wwg7zyaan7j763a1m-arrow-cpp-19.0.1.drv' failed with exit code 1;
       last 25 log lines:
       > /nix/store/x7w0rmkaam7aikclyhwdbn8wmmq29ma6-binutils-2.44/bin/ld: warning: libabsl_strings_internal.so.2505.0.0, needed by /nix/store/cx5fzs0swnfvavbdvi1zg1f4yfll0wnq-grpc-1.73.1/lib/libgrpc++.so.1.73.1, may conflict with libabsl_strings_internal.so.2407.0.0
       > /nix/store/x7w0rmkaam7aikclyhwdbn8wmmq29ma6-binutils-2.44/bin/ld: warning: libabsl_string_view.so.2505.0.0, needed by /nix/store/cx5fzs0swnfvavbdvi1zg1f4yfll0wnq-grpc-1.73.1/lib/libgrpc++.so.1.73.1, may conflict with libabsl_string_view.so.2407.0.0
       > /nix/store/x7w0rmkaam7aikclyhwdbn8wmmq29ma6-binutils-2.44/bin/ld: warning: libabsl_base.so.2505.0.0, needed by /nix/store/cx5fzs0swnfvavbdvi1zg1f4yfll0wnq-grpc-1.73.1/lib/libgrpc++.so.1.73.1, may conflict with libabsl_base.so.2407.0.0
       > /nix/store/x7w0rmkaam7aikclyhwdbn8wmmq29ma6-binutils-2.44/bin/ld: warning: libabsl_spinlock_wait.so.2505.0.0, needed by /nix/store/cx5fzs0swnfvavbdvi1zg1f4yfll0wnq-grpc-1.73.1/lib/libgrpc++.so.1.73.1, may conflict with libabsl_spinlock_wait.so.2407.0.0
       > /nix/store/x7w0rmkaam7aikclyhwdbn8wmmq29ma6-binutils-2.44/bin/ld: warning: libabsl_throw_delegate.so.2505.0.0, needed by /nix/store/cx5fzs0swnfvavbdvi1zg1f4yfll0wnq-grpc-1.73.1/lib/libgrpc++.so.1.73.1, may conflict with libabsl_throw_delegate.so.2407.0.0
       > /nix/store/x7w0rmkaam7aikclyhwdbn8wmmq29ma6-binutils-2.44/bin/ld: warning: libabsl_raw_logging_internal.so.2505.0.0, needed by /nix/store/cx5fzs0swnfvavbdvi1zg1f4yfll0wnq-grpc-1.73.1/lib/libgrpc++.so.1.73.1, may conflict with libabsl_raw_logging_internal.so.2407.0.0
       > /nix/store/x7w0rmkaam7aikclyhwdbn8wmmq29ma6-binutils-2.44/bin/ld: warning: libabsl_log_severity.so.2505.0.0, needed by /nix/store/cx5fzs0swnfvavbdvi1zg1f4yfll0wnq-grpc-1.73.1/lib/libgrpc++.so.1.73.1, may conflict with libabsl_log_severity.so.2407.0.0
       > /nix/store/x7w0rmkaam7aikclyhwdbn8wmmq29ma6-binutils-2.44/bin/ld: release/libarrow_flight.so.1900.1.0: undefined reference to `grpc_call_run_in_event_engine(grpc_call const*, absl::lts_20240722::AnyInvocable<void ()>)'
       > collect2: error: ld returned 1 exit status
       > [451/845] Building CXX object src/arrow/testing/CMakeFiles/arrow_filesystem_example.dir/examplefs.cc.o
       > [452/845] Building CXX object src/arrow/engine/CMakeFiles/arrow_substrait_objlib.dir/substrait/extension_set.cc.o
       > [453/845] Building CXX object src/arrow/flight/sql/CMakeFiles/arrow_flight_sql_objlib.dir/client.cc.o
       > [454/845] Building CXX object src/arrow/dataset/CMakeFiles/arrow_dataset_objlib.dir/scanner.cc.o
       > [455/845] Building CXX object src/arrow/engine/CMakeFiles/arrow_substrait_objlib.dir/substrait/type_internal.cc.o
       > [456/845] Building CXX object src/arrow/engine/CMakeFiles/arrow_substrait_objlib.dir/substrait/plan_internal.cc.o
       > [457/845] Building CXX object src/arrow/engine/CMakeFiles/arrow_substrait_objlib.dir/substrait/test_plan_builder.cc.o
       > [458/845] Building CXX object src/arrow/engine/CMakeFiles/arrow_substrait_objlib.dir/substrait/util_internal.cc.o
       > [459/845] Building CXX object src/arrow/engine/CMakeFiles/arrow_substrait_objlib.dir/substrait/extended_expression_internal.cc.o
       > [460/845] Building CXX object src/arrow/flight/sql/CMakeFiles/arrow_flight_sql_objlib.dir/server.cc.o
       > [461/845] Building CXX object src/arrow/engine/CMakeFiles/arrow_substrait_objlib.dir/substrait/serde.cc.o
       > [462/845] Building CXX object src/arrow/engine/CMakeFiles/arrow_substrait_objlib.dir/substrait/options.cc.o
       > [463/845] Building CXX object src/arrow/engine/CMakeFiles/arrow_substrait_objlib.dir/substrait/relation_internal.cc.o
       > [464/845] Building CXX object src/arrow/engine/CMakeFiles/arrow_substrait_objlib.dir/substrait/expression_internal.cc.o
       > [465/845] Building CXX object src/arrow/CMakeFiles/arrow-array-test.dir/array/array_test.cc.o
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/rpfwksnixm3kvi2wwg7zyaan7j763a1m-arrow-cpp-19.0.1.drv
error: 1 dependencies of derivation '/nix/store/balz7133x5hsm7hwwwv4v1nblj5gldn1-ceph-19.2.2.drv' failed to build
```
### Additional context

#425732 must be resolved before this.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.6-cachyos, NixOS, 25.11 (Xantusia), 25.11.20250708.9807714`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/bgl6ldj5ihbwcq8p42z3a0qzgqafgk2b-source`

### Notify maintainers

@adevress @alexanderkjeldaas @johanot @krav @nh2 @benaryorg
@aneeshusa This caused the build failure of `samba4Full`.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/426401
