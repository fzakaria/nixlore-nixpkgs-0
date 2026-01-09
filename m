From: "fdnt7" <fdnt7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: zed-editor
Date: Fri, 09 Jan 2026 21:59:20 +0000
Message-ID: <478546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478546
X-GitHub-Login: fdnt7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. Build `zed-editor-0.218.6` on `nixos-unstable` @ 3497aa5 with a `x86_64-linux` system.
2. Wait for the uncached build & check to finish (takes up to an hour or more).
3. Observe that `buildPhase` completed but `checkPhase` (the `cargo check`) fails.

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

https://hydra.nixos.org/build/318586233

### Relevant log output
```console
Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/yzl8mvnikj361mnrx8ig89c6pcjh0rrc-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/zed-editor-0.218.6-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
cargo-about@0.8.4 is already installed.
Generating cargo licenses
+ cargo about generate -c script/licenses/zed-licenses.toml script/licenses/template.md.hbs
2026-01-09 19:11:21.58471163 +00:00:00 [[31mERROR[0m] failed to parse license 'GPL-2.0-with-autoconf-exception' into a valid expression: GPL-2.0-with-autoconf-exception
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ a deprecated license identifier was used[0m
2026-01-09 19:11:21.599670533 +00:00:00 [[31mERROR[0m] failed to parse license 'GPL-3.0-with-autoconf-exception' into a valid expression: GPL-3.0-with-autoconf-exception
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ a deprecated license identifier was used[0m
2026-01-09 19:11:21.610670494 +00:00:00 [[31mERROR[0m] failed to parse license 'GPL-2.0-with-bison-exception' into a valid expression: GPL-2.0-with-bison-exception
^^^^^^^^^^^^^^^^^^^^^^^^^^^^ a deprecated license identifier was used[0m
2026-01-09 19:11:21.63675532 +00:00:00 [[31mERROR[0m] failed to parse license 'GPL-2.0-with-classpath-exception' into a valid expression: GPL-2.0-with-classpath-exception
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ a deprecated license identifier was used[0m
2026-01-09 19:11:21.648128868 +00:00:00 [[31mERROR[0m] failed to parse license 'GPL-2.0-with-font-exception' into a valid expression: GPL-2.0-with-font-exception
^^^^^^^^^^^^^^^^^^^^^^^^^^^ a deprecated license identifier was used[0m
2026-01-09 19:11:21.653252876 +00:00:00 [[31mERROR[0m] failed to parse license 'GPL-2.0-with-GCC-exception' into a valid expression: GPL-2.0-with-GCC-exception
^^^^^^^^^^^^^^^^^^^^^^^^^^ a deprecated license identifier was used[0m
2026-01-09 19:11:21.675096869 +00:00:00 [[31mERROR[0m] failed to parse license 'GPL-3.0-with-GCC-exception' into a valid expression: GPL-3.0-with-GCC-exception
^^^^^^^^^^^^^^^^^^^^^^^^^^ a deprecated license identifier was used[0m
2026-01-09 19:11:21.889400951 +00:00:00 [[31mERROR[0m] failed to parse license 'wxWindows' into a valid expression: wxWindows
^^^^^^^^^ a deprecated license identifier was used[0m
2026-01-09 19:11:23.026368817 +00:00:00 [[31mERROR[0m] failed to parse license 'BSD-2-Clause-FreeBSD' into a valid expression: BSD-2-Clause-FreeBSD
^^^^^^^^^^^^^^^^^^^^ a deprecated license identifier was used[0m
2026-01-09 19:11:23.039744413 +00:00:00 [[31mERROR[0m] failed to parse license 'BSD-2-Clause-NetBSD' into a valid expression: BSD-2-Clause-NetBSD
^^^^^^^^^^^^^^^^^^^ a deprecated license identifier was used[0m
2026-01-09 19:11:28.953703578 +00:00:00 [[31mERROR[0m] failed to parse license 'GPL-1.0' into a valid expression: GPL-1.0
^^^^^^^ a deprecated license identifier was used[0m
2026-01-09 19:11:29.189225132 +00:00:00 [[31mERROR[0m] failed to parse license 'GPL-2.0' into a valid expression: GPL-2.0
^^^^^^^ a deprecated license identifier was used[0m
2026-01-09 19:11:29.321146543 +00:00:00 [[31mERROR[0m] failed to parse license 'GPL-2.0-with-GCC-exception' into a valid expression: GPL-2.0-with-GCC-exception
^^^^^^^^^^^^^^^^^^^^^^^^^^ a deprecated license identifier was used[0m
2026-01-09 19:11:29.333869106 +00:00:00 [[31mERROR[0m] failed to parse license 'GPL-2.0-with-autoconf-exception' into a valid expression: GPL-2.0-with-autoconf-exception
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ a deprecated license identifier was used[0m
2026-01-09 19:11:29.340712596 +00:00:00 [[31mERROR[0m] failed to parse license 'GPL-2.0-with-bison-exception' into a valid expression: GPL-2.0-with-bison-exception
^^^^^^^^^^^^^^^^^^^^^^^^^^^^ a deprecated license identifier was used[0m
2026-01-09 19:11:29.350513449 +00:00:00 [[31mERROR[0m] failed to parse license 'GPL-2.0-with-classpath-exception' into a valid expression: GPL-2.0-with-classpath-exception
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ a deprecated license identifier was used[0m
2026-01-09 19:11:29.35685525 +00:00:00 [[31mERROR[0m] failed to parse license 'GPL-2.0-with-font-exception' into a valid expression: GPL-2.0-with-font-exception
^^^^^^^^^^^^^^^^^^^^^^^^^^^ a deprecated license identifier was used[0m
2026-01-09 19:11:29.506468382 +00:00:00 [[31mERROR[0m] failed to parse license 'GPL-3.0' into a valid expression: GPL-3.0
^^^^^^^ a deprecated license identifier was used[0m
2026-01-09 19:11:29.690045663 +00:00:00 [[31mERROR[0m] failed to parse license 'GPL-3.0-with-GCC-exception' into a valid expression: GPL-3.0-with-GCC-exception
^^^^^^^^^^^^^^^^^^^^^^^^^^ a deprecated license identifier was used[0m
2026-01-09 19:11:29.701197903 +00:00:00 [[31mERROR[0m] failed to parse license 'GPL-3.0-with-autoconf-exception' into a valid expression: GPL-3.0-with-autoconf-exception
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ a deprecated license identifier was used[0m
2026-01-09 19:11:30.60836235 +00:00:00 [[31mERROR[0m] failed to parse license 'LGPL-3.0' into a valid expression: LGPL-3.0
^^^^^^^^ a deprecated license identifier was used[0m
2026-01-09 19:11:34.703852114 +00:00:00 [[31mERROR[0m] failed to parse license 'bzip2-1.0.5' into a valid expression: bzip2-1.0.5
^^^^^^^^^^^ a deprecated license identifier was used[0m
2026-01-09 19:11:34.813534402 +00:00:00 [[31mERROR[0m] failed to parse license 'eCos-2.0' into a valid expression: eCos-2.0
^^^^^^^^ a deprecated license identifier was used[0m
2026-01-09 19:11:58.704165798 +00:00:00 [[31mERROR[0m] failed to parse license 'GPL-2.0' into a valid expression: GPL-2.0
^^^^^^^ a deprecated license identifier was used[0m
+ set +x
generate-licenses completed. See /build/source/assets/licenses.md
cargoBuildHook flags: -j 12 --target x86_64-unknown-linux-gnu --offline --profile release --package=zed --package=cli --package=remote_server
[1m[92m   Compiling[0m quote v1.0.41

<!-- truncated compiler outputs for brevity -->

[1m[92m   Compiling[0m nc v0.1.0 (/build/source/crates/nc)
[1m[92m    Finished[0m `release` profile [optimized + debuginfo] target(s) in 63m 03s
Finished cargoBuildHook
buildPhase completed in 1 hours 5 minutes 5 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
Executing cargoCheckHook
cargoCheckHook flags: -j 12 --profile release --target x86_64-unknown-linux-gnu --offline -- --skip=zed::tests::test_window_edit_state_restoring_enabled --skip=zed::tests::test_open_file_in_many_spaces --skip=zed::tests::test_open_non_existing_file --skip=test_open_paths_action
[1m[92m   Compiling[0m collections v0.1.0 (/build/source/crates/collections)

<!-- truncated compiler outputs for brevity -->

[1m[92m   Compiling[0m ui_prompt v0.1.0 (/build/source/crates/ui_prompt)
[1m[92m    Finished[0m `release` profile [optimized + debuginfo] target(s) in 50m 47s
[1m[92m     Running[0m unittests src/main.rs (target/x86_64-unknown-linux-gnu/release/deps/zed-628693d84f2df9a2)

running 27 tests
test zed::tests::test_bundled_settings_and_themes ... ok
test zed::tests::test_action_namespaces ... ok
test zed::tests::test_generate_keymap_json_schema_for_registered_actions ... ok
test zed::tests::test_base_keymap ... ok
test zed::tests::test_disabled_keymap_binding ... ok
test zed::open_listener::tests::test_wait_with_directory_waits_for_window_close ... FAILED
test zed::open_listener::tests::test_open_workspace_with_directory ... FAILED
test zed::open_listener::tests::test_open_workspace_with_nonexistent_files ... FAILED
test zed::open_listener::tests::test_parse_ssh_url ... ok
test zed::tests::test_disable_ai_crash ... FAILED
test zed::tests::test_bundled_files_editor ... ok
test zed::open_listener::tests::test_reuse_flag_functionality ... FAILED
test zed::tests::test_opening_project_settings_when_excluded ... ok
test zed::tests::test_new_empty_workspace ... FAILED
test zed::tests::test_open_add_new ... FAILED
test zed::tests::test_navigation ... FAILED
test zed::tests::test_open_paths ... FAILED
test zed::tests::test_open_entry ... FAILED
test zed::tests::test_window_edit_state_restoring_disabled ... FAILED
test zed::tests::test_prefer_focused_window ... FAILED
test zed::tests::test_opening_excluded_paths ... FAILED
test zed::tests::test_pane_actions ... FAILED
test zed::tests::test_save_conflicting_item ... FAILED
test zed::tests::test_reopening_closed_items ... FAILED
test zed::tests::test_open_and_save_new_file ... FAILED
test zed::tests::test_setting_language_when_saving_as_single_file_worktree ... FAILED
test zed::tests::test_bundled_languages ... ok

failures:

---- zed::open_listener::tests::test_wait_with_directory_waits_for_window_close stdout ----
[90m[[0m2026-01-09T21:06:14Z [1m[31mERROR[0m client::telemetry[90m][0m Failed to load /etc/os-release, /usr/lib/os-release, or /var/run/os-release

thread 'zed::open_listener::tests::test_wait_with_directory_waits_for_window_close' (26763) panicked at /build/source/crates/gpui/src/app/entity_map.rs:116:36:
cannot update language_model::api_key::ApiKeyState while it is already being updated
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- zed::open_listener::tests::test_open_workspace_with_directory stdout ----
[90m[[0m2026-01-09T21:06:14Z [1m[31mERROR[0m client::telemetry[90m][0m Failed to load /etc/os-release, /usr/lib/os-release, or /var/run/os-release

thread 'zed::open_listener::tests::test_open_workspace_with_directory' (26759) panicked at /build/source/crates/gpui/src/app/entity_map.rs:116:36:
cannot update language_model::api_key::ApiKeyState while it is already being updated

---- zed::open_listener::tests::test_open_workspace_with_nonexistent_files stdout ----
[90m[[0m2026-01-09T21:06:14Z [1m[31mERROR[0m client::telemetry[90m][0m Failed to load /etc/os-release, /usr/lib/os-release, or /var/run/os-release

thread 'zed::open_listener::tests::test_open_workspace_with_nonexistent_files' (26760) panicked at /build/source/crates/gpui/src/app/entity_map.rs:116:36:
cannot update language_model::api_key::ApiKeyState while it is already being updated

---- zed::tests::test_disable_ai_crash stdout ----
[90m[[0m2026-01-09T21:06:14Z [1m[31mERROR[0m client::telemetry[90m][0m Failed to load /etc/os-release, /usr/lib/os-release, or /var/run/os-release
[90m[[0m2026-01-09T21:06:14Z [1m[31mERROR[0m client::telemetry[90m][0m Failed to load /etc/os-release, /usr/lib/os-release, or /var/run/os-release

thread 'zed::tests::test_disable_ai_crash' (26769) panicked at /build/source/crates/gpui/src/app/entity_map.rs:116:36:
cannot update language_model::api_key::ApiKeyState while it is already being updated

---- zed::open_listener::tests::test_reuse_flag_functionality stdout ----
[90m[[0m2026-01-09T21:06:14Z [1m[31mERROR[0m client::telemetry[90m][0m Failed to load /etc/os-release, /usr/lib/os-release, or /var/run/os-release

thread 'zed::open_listener::tests::test_reuse_flag_functionality' (26762) panicked at crates/gpui/src/app/entity_map.rs:301:18:
called `Option::unwrap()` on a `None` value

---- zed::tests::test_new_empty_workspace stdout ----
[90m[[0m2026-01-09T21:06:14Z [1m[31mERROR[0m client::telemetry[90m][0m Failed to load /etc/os-release, /usr/lib/os-release, or /var/run/os-release

thread 'zed::tests::test_new_empty_workspace' (26774) panicked at crates/gpui/src/app/entity_map.rs:301:18:
called `Option::unwrap()` on a `None` value

---- zed::tests::test_open_add_new stdout ----
[90m[[0m2026-01-09T21:06:14Z [1m[31mERROR[0m client::telemetry[90m][0m Failed to load /etc/os-release, /usr/lib/os-release, or /var/run/os-release

thread 'zed::tests::test_open_add_new' (26775) panicked at crates/gpui/src/app/entity_map.rs:301:18:
called `Option::unwrap()` on a `None` value

---- zed::tests::test_navigation stdout ----
[90m[[0m2026-01-09T21:06:14Z [1m[31mERROR[0m client::telemetry[90m][0m Failed to load /etc/os-release, /usr/lib/os-release, or /var/run/os-release
[90m[[0m2026-01-09T21:06:14Z [1m[31mERROR[0m client::telemetry[90m][0m Failed to load /etc/os-release, /usr/lib/os-release, or /var/run/os-release

thread 'zed::tests::test_navigation' (26773) panicked at crates/gpui/src/app/entity_map.rs:301:18:
called `Option::unwrap()` on a `None` value

---- zed::tests::test_open_paths stdout ----
[90m[[0m2026-01-09T21:06:14Z [1m[31mERROR[0m client::telemetry[90m][0m Failed to load /etc/os-release, /usr/lib/os-release, or /var/run/os-release

thread 'zed::tests::test_open_paths' (26797) panicked at crates/gpui/src/app/entity_map.rs:301:18:
called `Option::unwrap()` on a `None` value

---- zed::tests::test_open_entry stdout ----
[90m[[0m2026-01-09T21:06:14Z [1m[31mERROR[0m client::telemetry[90m][0m Failed to load /etc/os-release, /usr/lib/os-release, or /var/run/os-release
[90m[[0m2026-01-09T21:06:14Z [1m[31mERROR[0m client::telemetry[90m][0m Failed to load /etc/os-release, /usr/lib/os-release, or /var/run/os-release

thread 'zed::tests::test_open_entry' (26784) panicked at crates/gpui/src/app/entity_map.rs:301:18:
called `Option::unwrap()` on a `None` value

---- zed::tests::test_window_edit_state_restoring_disabled stdout ----
[90m[[0m2026-01-09T21:06:14Z [1m[31mERROR[0m client::telemetry[90m][0m Failed to load /etc/os-release, /usr/lib/os-release, or /var/run/os-release

thread 'zed::tests::test_window_edit_state_restoring_disabled' (26817) panicked at crates/gpui/src/app/entity_map.rs:301:18:
called `Option::unwrap()` on a `None` value

---- zed::tests::test_prefer_focused_window stdout ----
[90m[[0m2026-01-09T21:06:14Z [1m[31mERROR[0m client::telemetry[90m][0m Failed to load /etc/os-release, /usr/lib/os-release, or /var/run/os-release
[90m[[0m2026-01-09T21:06:14Z [1m[31mERROR[0m client::telemetry[90m][0m Failed to load /etc/os-release, /usr/lib/os-release, or /var/run/os-release

thread 'zed::tests::test_prefer_focused_window' (26807) panicked at crates/gpui/src/app/entity_map.rs:301:18:
called `Option::unwrap()` on a `None` value

---- zed::tests::test_opening_excluded_paths stdout ----
[90m[[0m2026-01-09T21:06:14Z [1m[31mERROR[0m client::telemetry[90m][0m Failed to load /etc/os-release, /usr/lib/os-release, or /var/run/os-release
[90m[[0m2026-01-09T21:06:14Z [1m[31mERROR[0m client::telemetry[90m][0m Failed to load /etc/os-release, /usr/lib/os-release, or /var/run/os-release

thread 'zed::tests::test_opening_excluded_paths' (26798) panicked at crates/gpui/src/app/entity_map.rs:301:18:
called `Option::unwrap()` on a `None` value

---- zed::tests::test_pane_actions stdout ----
[90m[[0m2026-01-09T21:06:14Z [1m[31mERROR[0m client::telemetry[90m][0m Failed to load /etc/os-release, /usr/lib/os-release, or /var/run/os-release
[90m[[0m2026-01-09T21:06:14Z [1m[31mERROR[0m client::telemetry[90m][0m Failed to load /etc/os-release, /usr/lib/os-release, or /var/run/os-release

thread 'zed::tests::test_pane_actions' (26800) panicked at crates/gpui/src/app/entity_map.rs:301:18:
called `Option::unwrap()` on a `None` value

---- zed::tests::test_save_conflicting_item stdout ----
[90m[[0m2026-01-09T21:06:14Z [1m[31mERROR[0m client::telemetry[90m][0m Failed to load /etc/os-release, /usr/lib/os-release, or /var/run/os-release
[90m[[0m2026-01-09T21:06:14Z [1m[31mERROR[0m client::telemetry[90m][0m Failed to load /etc/os-release, /usr/lib/os-release, or /var/run/os-release

thread 'zed::tests::test_save_conflicting_item' (26809) panicked at crates/gpui/src/app/entity_map.rs:301:18:
called `Option::unwrap()` on a `None` value

---- zed::tests::test_reopening_closed_items stdout ----
[90m[[0m2026-01-09T21:06:14Z [1m[31mERROR[0m client::telemetry[90m][0m Failed to load /etc/os-release, /usr/lib/os-release, or /var/run/os-release
[90m[[0m2026-01-09T21:06:14Z [1m[31mERROR[0m client::telemetry[90m][0m Failed to load /etc/os-release, /usr/lib/os-release, or /var/run/os-release

thread 'zed::tests::test_reopening_closed_items' (26808) panicked at crates/gpui/src/app/entity_map.rs:301:18:
called `Option::unwrap()` on a `None` value

---- zed::tests::test_open_and_save_new_file stdout ----
[90m[[0m2026-01-09T21:06:14Z [1m[31mERROR[0m client::telemetry[90m][0m Failed to load /etc/os-release, /usr/lib/os-release, or /var/run/os-release
[90m[[0m2026-01-09T21:06:14Z [1m[31mERROR[0m client::telemetry[90m][0m Failed to load /etc/os-release, /usr/lib/os-release, or /var/run/os-release

thread 'zed::tests::test_open_and_save_new_file' (26780) panicked at crates/gpui/src/app/entity_map.rs:301:18:
called `Option::unwrap()` on a `None` value

---- zed::tests::test_setting_language_when_saving_as_single_file_worktree stdout ----
[90m[[0m2026-01-09T21:06:14Z [1m[31mERROR[0m client::telemetry[90m][0m Failed to load /etc/os-release, /usr/lib/os-release, or /var/run/os-release
[90m[[0m2026-01-09T21:06:14Z [1m[31mERROR[0m client::telemetry[90m][0m Failed to load /etc/os-release, /usr/lib/os-release, or /var/run/os-release

thread 'zed::tests::test_setting_language_when_saving_as_single_file_worktree' (26813) panicked at crates/gpui/src/app/entity_map.rs:301:18:
called `Option::unwrap()` on a `None` value


failures:
    zed::open_listener::tests::test_open_workspace_with_directory
    zed::open_listener::tests::test_open_workspace_with_nonexistent_files
    zed::open_listener::tests::test_reuse_flag_functionality
    zed::open_listener::tests::test_wait_with_directory_waits_for_window_close
    zed::tests::test_disable_ai_crash
    zed::tests::test_navigation
    zed::tests::test_new_empty_workspace
    zed::tests::test_open_add_new
    zed::tests::test_open_and_save_new_file
    zed::tests::test_open_entry
    zed::tests::test_open_paths
    zed::tests::test_opening_excluded_paths
    zed::tests::test_pane_actions
    zed::tests::test_prefer_focused_window
    zed::tests::test_reopening_closed_items
    zed::tests::test_save_conflicting_item
    zed::tests::test_setting_language_when_saving_as_single_file_worktree
    zed::tests::test_window_edit_state_restoring_disabled

test result: FAILED. 9 passed; 18 failed; 0 ignored; 0 measured; 4 filtered out; finished in 1.81s

[1m[91merror[0m: test failed, to rerun pass `--lib`
```
### Additional context

Seems like no other builds in hydra for `zed-editor-0.218.6` succeeded either: https://hydra.nixos.org/search?query=zed-editor-0.218.6. Most of them are either not built yet or failed during `checkPhase` in a similar fashion (although the test cases they fail on differ slightly).
Relevant log output has been truncated to fit within the character limit - full nix log can be accessed here: [nix_log__nix_store_0k8kgis15b2qgm21jqs7fm0x3b6c8d88-zed-editor-0.218.6.drv.log](https://github.com/user-attachments/files/24536061/nix_log__nix_store_0k8kgis15b2qgm21jqs7fm0x3b6c8d88-zed-editor-0.218.6.drv.log)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.3, NixOS, 26.05 (Yarara), 26.05.20260107.5912c17`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - nixpkgs: `/nix/store/i77jvi0qh4kddj4hraizq1j0c028q05l-source`

### Notify maintainers

@GaetanLepage
@niklaskorz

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
GitHub: https://github.com/NixOS/nixpkgs/issues/478546
