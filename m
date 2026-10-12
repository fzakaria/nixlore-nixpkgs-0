From: "archandanime" <archandanime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/nixos-enter: validate options requiring arguments
Date: Mon, 12 Oct 2026 06:22:27 +0000
Message-ID: <573077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573077
X-GitHub-Login: archandanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When `nixos-enter` is invoked with an option requiring an argument (`--root`, `--system`, or `--command`/`-c`) as the final parameter, the script unconditionally executes `shift 1` on an empty parameter list:

```bash
$ sudo nixos-enter --root
$ echo $?
1
```

Because `shift 1` fails on the empty positional parameters and `set -e` is active, the script silently aborts with exit code `1` without providing any diagnostic message to the user.

**Changes:**

- Add a check `[ -z "$1" ]` before shifting for `--root`, `--system`, and `--command`/`-c`
- Output `$0: '$i' requires an argument` to stderr and exit with `1`

**Testing:**

Verified manually with `./result/bin/nixos-enter`:

```bash
$ ./result/bin/nixos-enter --root
./result/bin/nixos-enter: '--root' requires an argument
$ echo $?
1

$ ./result/bin/nixos-enter -c
./result/bin/nixos-enter: '-c' requires an argument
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
GitHub: https://github.com/NixOS/nixpkgs/pull/573077
base-commit: 9535c008f4e31a43dc0b95fa59a6a63c6f8948b6
