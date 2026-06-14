From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.*-oss: 2025.3.* -> 2026.1.*; migrate build process to bazel_8
Date: Sun, 14 Jun 2026 18:42:06 +0000
Message-ID: <531637.c4702687311@nixpkgs.nixlore.dev>
In-Reply-To: <531637@nixpkgs.nixlore.dev>
References: <531637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531637#issuecomment-4702687311
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After rebase the Rust example unfortunately no longer builds for me:

```
^M[111 / 114] [Prepa] @@rules_rust++i+rules_rust_tinyjson//:tinyjson
^MERROR: /build/tmp.lNP0tLAv3s/.cache/bazel/_bazel_nixbld/8d461572ee98f73f1c786ab95dc113fa/external/rules_rust++i+rules_rust_tinyjson/BUILD.bazel:4:37: Compiling Rust (without process_wrapper) rlib tinyjson (4 files) [for tool] failed: (Exit 1): bootstrap_process_wrapper.sh failed: error executing Rustc command (from target @@rules_rust++i+rules_rust_tinyjson//:tinyjson)
  (cd /build/tmp.lNP0tLAv3s/.cache/bazel/_bazel_nixbld/8d461572ee98f73f1c786ab95dc113fa/sandbox/linux-sandbox/1/execroot/_main && \
  exec env - \
    CARGO_CFG_TARGET_ARCH=x86_64 \
    CARGO_CFG_TARGET_OS=linux \
    CARGO_CRATE_NAME=tinyjson \
    CARGO_MANIFEST_DIR='${pwd}/external/rules_rust++i+rules_rust_tinyjson' \
    CARGO_PKG_AUTHORS='' \
    CARGO_PKG_DESCRIPTION='' \
    CARGO_PKG_HOMEPAGE='' \
    CARGO_PKG_NAME=tinyjson \
    CARGO_PKG_VERSION=0.0.0 \
    CARGO_PKG_VERSION_MAJOR=0 \
    CARGO_PKG_VERSION_MINOR=0 \
    CARGO_PKG_VERSION_PATCH=0 \
    CARGO_PKG_VERSION_PRE='' \
    REPOSITORY_NAME=rules_rust++i+rules_rust_tinyjson \
  bazel-out/k8-opt-exec/bin/external/rules_rust+/util/process_wrapper/bootstrap_process_wrapper.sh -- bazel-out/k8-opt-exec/bin/external/rules_rust++rust+rust_linux_x86_64__x86_64-unknown-linux-gnu__stable_tools/rust_toolchain/bin/rustc external/rules_rust++i+rules_rust_tinyjson/src/lib.rs '--crate-name=tinyjson' '--crate-type=rlib' '--error-format=human' '--codegen=metadata=-1317710085' '--codegen=extra-filename=-1317710085' '--out-dir=bazel-out/k8-opt-exec/bin/external/rules_rust++i+rules_rust_tinyjson' '--codegen=opt-level=3' '--codegen=debuginfo=0' '--codegen=strip=debuginfo' '--remap-path-prefix=${pwd}=.' '--emit=dep-info,link' '--color=always' '--target=x86_64-unknown-linux-gnu' -L bazel-out/k8-opt-exec/bin/external/rules_rust++rust+rust_linux_x86_64__x86_64-unknown-linux-gnu__stable_tools/rust_toolchain/lib/rustlib/x86_64-unknown-linux-gnu/lib '--edition=2018' '-Cembed-bitcode=no' '--sysroot=bazel-out/k8-opt-exec/bin/external/rules_rust++rust+rust_linux_x86_64__x86_64-unknown-linux-gnu__stable_tools/rust_toolchain' '-Cstrip=debuginfo')
# Configuration: a5bb51950e23c88a21443fa2dddb28907bc0d01c300bfca7e51d3ae0e93e0519
# Execution platform: @@platforms//host:host

Use --sandbox_debug to see verbose messages from the sandbox and retain the sandbox build root for debugging
src/main/tools/linux-sandbox-pid1.cc:566: "execvp(bazel-out/k8-opt-exec/bin/external/rules_rust+/util/process_wrapper/bootstrap_process_wrapper.sh, 0x5555555d5290)": No such file or directory
[111 / 114] @@rules_rust++i+rules_rust_tinyjson//:tinyjson; 0s linux-sandbox
^MTarget //:bin failed to build
[112 / 114] checking cached actions
^MINFO: Elapsed time: 4.569s, Critical Path: 0.27s
[112 / 114] checking cached actions
^MINFO: 112 processes: 112 internal.
[112 / 114] checking cached actions
^MERROR: Build did NOT complete successfully
```

Probably needs the shebang patched: https://github.com/bazelbuild/rules_rust/blob/main/util/process_wrapper/private/process_wrapper.sh#L1

but no idea why it works on master then?
