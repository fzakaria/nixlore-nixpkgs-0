From: "k-soomro" <k-soomro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lazyjj: test failed, to rerun pass `--bin lazyjj`
Date: Mon, 08 Sep 2025 13:05:48 +0000
Message-ID: <441205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441205
X-GitHub-Login: k-soomro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

lazyjj fails to build with the following log file:
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/6ss0jfn2b382g5255hlgswx6flxv37i7-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /private/tmp/nix-build-lazyjj-0.5.0.drv-0/source/Cargo.lock and /private/tmp/nix-build-lazyjj-0.5.0.drv-0/lazyjj-0.5.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
cargoBuildHook flags: -j 12 --target aarch64-apple-darwin --offline --profile release
   Compiling proc-macro2 v1.0.93
   Compiling unicode-ident v1.0.16
   Compiling libc v0.2.169
   Compiling serde v1.0.217
   Compiling cfg-if v1.0.0
   Compiling autocfg v1.4.0
   Compiling log v0.4.25
   Compiling rustversion v1.0.19
   Compiling equivalent v1.0.2
   Compiling allocator-api2 v0.2.21
   Compiling memchr v2.7.4
   Compiling smallvec v1.14.0
   Compiling foldhash v0.1.4
   Compiling heck v0.5.0
   Compiling parking_lot_core v0.9.10
   Compiling hashbrown v0.15.2
   Compiling ident_case v1.0.1
   Compiling strsim v0.11.1
   Compiling once_cell v1.20.3
   Compiling signal-hook v0.3.17
   Compiling lock_api v0.4.12
   Compiling fnv v1.0.7
   Compiling ryu v1.0.19
   Compiling either v1.13.0
   Compiling rustix v0.38.44
   Compiling scopeguard v1.2.0
   Compiling itoa v1.0.14
   Compiling powerfmt v0.2.0
   Compiling zerocopy v0.8.18
   Compiling paste v1.0.15
   Compiling getrandom v0.3.1
   Compiling deranged v0.3.11
   Compiling itertools v0.13.0
   Compiling indoc v2.0.5
   Compiling static_assertions v1.1.0
...skipping...


---- commander::log::tests::get_log stdout ----
Error: error: unexpected argument '--config-toml' found

  tip: a similar argument exists: '--config'

Usage: jj log --template <TEMPLATE> --no-pager --color <WHEN> --quiet --config <NAME=VALUE> [FILESETS]...

For more information, try '--help'.


---- commander::log::tests::get_commit_show stdout ----
Error: Failed getting current head

Caused by:
    error: unexpected argument '--config-toml' found

      tip: a similar argument exists: '--config'

    Usage: jj log --no-graph --template <TEMPLATE> --revisions <REVSETS> --limit <LIMIT> --no-pager --color <WHEN> --quiet --config <NAME=VALUE> [FILESETS]...

    For more information, try '--help'.



failures:
    commander::bookmarks::tests::get_bookmark_show
    commander::bookmarks::tests::get_bookmarks
    commander::bookmarks::tests::get_bookmarks_list
    commander::files::tests::get_conflicts
    commander::files::tests::get_file_diff
    commander::files::tests::get_files
    commander::jj::tests::create_bookmark
    commander::jj::tests::create_bookmark_commit
    commander::jj::tests::delete_bookmark
    commander::jj::tests::forget_bookmark
    commander::jj::tests::rename_bookmark
    commander::jj::tests::run_abandon
    commander::jj::tests::run_describe
    commander::jj::tests::run_edit
    commander::jj::tests::run_new
    commander::jj::tests::set_bookmark_commit
    commander::log::tests::check_revision_immutable
    commander::log::tests::get_bookmark_head
    commander::log::tests::get_commit_parent
    commander::log::tests::get_commit_show
    commander::log::tests::get_head_latest
    commander::log::tests::get_log
    commander::tests::test_repo

test result: FAILED. 0 passed; 23 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.17s

error: test failed, to rerun pass `--bin lazyjj`
```
### Steps to reproduce

Add lazyjj to nix-darwin and switch profile.

### Expected behaviour

The package should compile correctly.

### Screenshots

_No response_

### Relevant log output
```console
Please see above.
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.0.0) 2.26.3`
 - nixpkgs: `/nix/store/ibws0zkigqq72l9269vx70isbcg5r0hp-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@colemickens

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/441205
