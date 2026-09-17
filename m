From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] systemd-lsp: 2026.01.06 -> 2026.08.03, modernize
Date: Thu, 17 Sep 2026 18:22:51 +0000
Message-ID: <564307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564307
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/JFryy/systemd-lsp/compare/v2026.01.06...v2026.08.03

Fix stopped version updates since v2026.01.17

* https://nixpkgs-update-logs.nix-community.org/systemd-lsp/2026-09-07.log
* https://nixpkgs-update-logs.nix-community.org/systemd-lsp/2026-01-21.log
```
Raw command: nix-build --option sandbox true --arg config "{ allowUnfree = true; allowAliases = false; }" --arg overlays "[ ]" -A systemd-lsp
nix build failed.
---- test_cli_nonexistent_file stdout ----

thread 'test_cli_nonexistent_file' (2329) panicked at tests/cli_tests.rs:31:10:
Failed to execute systemd-lsp: Os { code: 2, kind: NotFound, message: "No such file or directory" }

---- test_cli_example_with_errors stdout ----

thread 'test_cli_example_with_errors' (2327) panicked at tests/cli_tests.rs:31:10:
Failed to execute systemd-lsp: Os { code: 2, kind: NotFound, message: "No such file or directory" }

---- test_expected_error_count stdout ----

thread 'test_expected_error_count' (2333) panicked at tests/cli_tests.rs:31:10:
Failed to execute systemd-lsp: Os { code: 2, kind: NotFound, message: "No such file or directory" }


failures:
    test_cli_directory_non_recursive
    test_cli_directory_recursive
    test_cli_example_with_errors
    test_cli_multiple_files
    test_cli_nonexistent_file
    test_cli_valid_service_file
    test_cli_warnings_only
    test_expected_error_count
    test_line_numbers_in_output

test result: FAILED. 0 passed; 9 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.21s

[1m[91merror[0m: test failed, to rerun pass `--test cli_tests`
 
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/564307
base-commit: 9e597d73df3d79c9936c4824c99ca1031b17382d
