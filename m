From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustc: use real directories in the fastCross
Date: Mon, 26 Oct 2026 14:14:43 +0000
Message-ID: <579217.c6418213020@nixpkgs.nixlore.dev>
In-Reply-To: <579217@nixpkgs.nixlore.dev>
References: <579217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579217#issuecomment-6418213020
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 579217`
Commit: `729547e814d5d9c72a71ebd3604cf2c7aa4103e7`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- lixStatic
- rcp

  :white_check_mark: 16 packages built:

- cynthion
- extism-js
- immich
- me3
- nnd
- python313Packages.cynthion
- python314Packages.cynthion
- rosecFull
- scuba
- zellijPlugins.autolock
- zellijPlugins.cb
- zellijPlugins.jbz
- zellijPlugins.vim-zellij-navigator
- zellijPlugins.workspace
- zellijPlugins.zjframes
- zellijPlugins.zjstatus

---

lixStatic
<pre>Program capnp found: YES (/nix/store/5n9k89vrzf55c83kkhgrbaafifqhx5wz-capnproto-1.5.0/bin/capnp)
Configuring capnpc_wrapper.configured using configuration
Program hexdump found: YES (/nix/store/3yr53grpp9cfny1ybqsbwd9qgsl9yvlc-util-linux-minimal-2.42.4-bin/bin/hexdump)
Configuring config.h using configuration
Run-time dependency rnix-0.12-rs found: NO  (tried pkg-config and cmake)
Looking for a fallback subproject for the dependency rnix-0.12-rs

Executing subproject rnix-0.12-rs method cargo for machine: host

lix/lix-doc/meson.build:1: WARNING: Cargo subproject is an experimental feature and has no backwards compatibility guarantees.

lix/lix-doc/meson.build:1:7: ERROR: Unknown compiler(s): [[&#x27;rustc&#x27;]]
The following exception(s) were encountered:
Using `rustc` failed: Unable to detect linker for compiler `clang -Wl,--version`
stdout:
stderr: clang: error: unable to execute command: posix_spawn failed: No such file or directory
clang: error: linker command failed with exit code 1 (use -v to see invocation)

A full log can be found at /build/source/build/meson-logs/meson-log.txt</pre>

rcp
<pre>test walk_driver::tests::max_files_in_flight_tests::stale_directory_hint_closes_admits_and_reclassifies ... ok
test walk_driver::tests::max_files_in_flight_tests::successful_leaf_holds_admission_through_visitor ... ok
test walk_driver::tests::task_scope_waits_for_an_unpolled_child_to_finish_dropping ... ok
test walk_driver::tests::task_scope_waits_for_an_unpolled_spawn_to_be_cancelled ... ok

failures:

---- safedir::tests::make_dir_creates_and_returns_usable_dir stdout ----

thread &#x27;safedir::tests::make_dir_creates_and_returns_usable_dir&#x27; (53754) panicked at common/src/safedir.rs:4209:9:
child.txt not found in []
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    safedir::tests::make_dir_creates_and_returns_usable_dir

test result: FAILED. 718 passed; 1 failed; 18 ignored; 0 measured; 0 filtered out; finished in 162.25s

error: test failed, to rerun pass `-p rcp-tools-common --lib`</pre>
