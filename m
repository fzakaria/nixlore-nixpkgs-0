From: "TymanWasTaken" <TymanWasTaken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gram
Date: Thu, 29 Oct 2026 20:40:13 +0000
Message-ID: <580671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580671
X-GitHub-Login: TymanWasTaken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. Attempt to use `gram` package from latest nixpkgs-unstable branch
2. Substituter fails (I presume local would too, but I don't have the time to try and recompile all of gram)

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/350806819

### Relevant log output

```console
structuredAttrs is enabled
Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/7r0yzzhpblladfb20s2ld131vmfa85xx-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/gram-3.4.1-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Executing cargoBuildHook
cargoBuildHook flags: -j 2 --target x86_64-unknown-linux-gnu --offline --profile release --package=gram --package=cli --package=remote_server --package=extension_cli
   Compiling proc-macro2 v1.0.107
   Compiling quote v1.0.47
   Compiling unicode-ident v1.0.27
   Compiling libc v0.2.191
   Compiling serde_core v1.0.229
   Compiling syn v3.0.9
   Compiling jobserver v0.1.35
   Compiling shlex v2.0.1
   Compiling find-msvc-tools v0.1.14
   Compiling cc v1.2.67
   [elided cargo package compilation output to get around github character limit]
   Compiling terminal_view v3.4.1 (/build/source/crates/terminal_view)
   Compiling settings_ui v3.4.1 (/build/source/crates/settings_ui)
   Compiling vim v3.4.1 (/build/source/crates/vim)
   Compiling keymap_editor v3.4.1 (/build/source/crates/keymap_editor)
   Compiling outline_panel v3.4.1 (/build/source/crates/outline_panel)
   Compiling recent_projects v3.4.1 (/build/source/crates/recent_projects)
   Compiling snippets_ui v3.4.1 (/build/source/crates/snippets_ui)
   Compiling toolchain_selector v3.4.1 (/build/source/crates/toolchain_selector)
   Compiling language_selector v3.4.1 (/build/source/crates/language_selector)
   Compiling debugger_ui v3.4.1 (/build/source/crates/debugger_ui)
   Compiling repl v3.4.1 (/build/source/crates/repl)
   Compiling git_ui v3.4.1 (/build/source/crates/git_ui)
   Compiling project_panel v3.4.1 (/build/source/crates/project_panel)
   Compiling git_graph v3.4.1 (/build/source/crates/git_graph)
    Finished `release` profile [optimized] target(s) in 9m 03s
------------
 Nextest run ID 55ae8ec6-ce64-4816-8580-6e3b9a791e8a with nextest profile: default
    Starting 33 tests across 2 binaries
        PASS [   0.227s] gram gram::open_listener::tests::test_open_workspace_with_directory
        PASS [   0.228s] gram gram::open_listener::tests::test_open_workspace_with_nonexistent_files
        PASS [   0.041s] gram gram::open_listener::tests::test_parse_git_clone_url_with_encoding
        PASS [   0.044s] gram gram::open_listener::tests::test_parse_git_clone_url
        PASS [   0.052s] gram gram::open_listener::tests::test_parse_git_clone_url_without_slash
        PASS [   0.076s] gram gram::open_listener::tests::test_parse_ssh_url
        PASS [   0.093s] gram gram::open_listener::tests::test_wait_with_directory_waits_for_window_close
        PASS [   0.157s] gram gram::open_listener::tests::test_reuse_flag_functionality
        PASS [   0.045s] gram gram::tests::test_action_namespaces
        PASS [   0.067s] gram gram::tests::test_base_keymap
        PASS [   0.081s] gram gram::tests::test_bundled_files_editor
        PASS [   0.033s] gram gram::tests::test_bundled_settings_and_themes
        PASS [   0.064s] gram gram::tests::test_disabled_keymap_binding
        PASS [   0.057s] gram gram::tests::test_generate_keymap_json_schema_for_registered_actions
        PASS [   0.345s] gram gram::tests::test_navigation
        PASS [   0.102s] gram gram::tests::test_new_empty_workspace
        PASS [   0.127s] gram gram::tests::test_open_add_new
        PASS [   0.263s] gram gram::tests::test_open_and_save_new_file
        PASS [   0.150s] gram gram::tests::test_open_entry
        PASS [   0.176s] gram gram::tests::test_open_file_in_many_spaces
        PASS [   0.157s] gram gram::tests::test_open_non_existing_file
        PASS [   0.165s] gram gram::tests::test_open_paths
        PASS [   0.125s] gram gram::tests::test_open_paths_action
        PASS [   0.103s] gram gram::tests::test_opening_excluded_paths
        PASS [   0.046s] gram gram::tests::test_opening_project_settings_when_excluded
        PASS [   0.113s] gram gram::tests::test_pane_actions
        PASS [   0.147s] gram gram::tests::test_prefer_focused_window
        PASS [   0.415s] gram gram::tests::test_reopening_closed_items
        PASS [   0.139s] gram gram::tests::test_save_conflicting_item
        PASS [   0.233s] gram gram::tests::test_setting_language_when_saving_as_single_file_worktree
        PASS [   0.213s] gram gram::tests::test_window_edit_state_restoring_disabled
        PASS [   0.167s] gram gram::tests::test_window_edit_state_restoring_enabled
        PASS [   3.568s] gram gram::tests::test_bundled_languages
------------
     Summary [   4.118s] 33 tests run: 33 passed, 0 skipped
Finished cargoNextestHook
checkPhase completed in 9 minutes 10 seconds
Running phase: installPhase
/nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup: line 1788: /nix/store/8cnhrwiqfi0bdc1agc88zx52ggpm5dbn-envsubst-1.4.3/bin/envsubst: No such file or directory
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.11, NixOS, 26.11 (Zokor), 26.11.20261017.09063bd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/fjr02205wq70r3vghhfbfzv5g97nr4ya-source`



### Notify maintainers

@niklaskorz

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
GitHub: https://github.com/NixOS/nixpkgs/issues/580671
