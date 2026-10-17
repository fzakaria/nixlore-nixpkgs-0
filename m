From: "archandanime" <archandanime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/nixos-install: validate options requiring arguments
Date: Sat, 17 Oct 2026 12:34:37 +0000
Message-ID: <575232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575232
X-GitHub-Login: archandanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up to commit f20cd90 (where `log()` was defined for missing argument errors).

Options like `--file` and `--attr` properly check if an argument was provided:

```bash
--file|-f)
    if [ -z "$1" ]; then
        log "$0: '$i' requires an argument"
        exit 1
    fi
```

However, other flags consuming arguments (`--root`, `--channel`, `--system`, `--flake`, `--max-jobs`) unconditionally ran `shift 1`. When invoked with a trailing flag without an argument (e.g. `nixos-install --root`), `shift 1` fails on an empty parameter list, causing bash to silently abort with exit code `1` under `set -e`.

**Changes:**

- Add `[ -z "$1" ]` checks before shifting for `--max-jobs`, `--root`, `--system`, `--flake`, and `--channel`.
- Report `$0: '$i' requires an argument` via `log` and exit with `1`.

**Testing:**

```bash
$ nix-build -A nixos-install
/nix/store/znqsv634klrargdgha5nz6j390cxmjv2-nixos-install

$ ./result/bin/nixos-install --root
./result/bin/nixos-install: '--root' requires an argument
$ echo $?
1

$ ./result/bin/nixos-install --channel
./result/bin/nixos-install: '--channel' requires an argument
$ echo $?
1

$ ./result/bin/nixos-install --max-jobs
./result/bin/nixos-install: '--max-jobs' requires an argument
$ echo $?
1
```

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/575232
base-commit: 7b95b92ff6a0f40f50a0fb2921dde8d895791a27
