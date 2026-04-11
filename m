From: "langsjo" <langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] github-copilot-cli: fix shell errors inside `nix develop` environments
Date: Sat, 11 Apr 2026 23:53:24 +0000
Message-ID: <509133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509133
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A `nix develop` environment (note: `nix-shell` environments work fine however) adds a
non-interactive bash (`bashNonInteractive`) to early in `PATH`, which breaks copilot's shell
commands with errors like:
```bash
❯ Try running a series of commands and see if you see their output

● Running a few diagnostic shell commands (pwd, ls, uname, date, whoami, id, env, git status, df) to capture their output. This shows current directory contents and basic system info. Now
  executing the commands.

● Run diagnostic shell commands (shell)
  │ pwd ; echo '--- ls -la ---' ; ls -la --color=never || true ; echo '--- uname -a ---' ; uname -a || true ; echo '--- date ---' ; date -u || true ; echo '--- whoami ---' ; whoami || true ;
  │ echo '--- id ---' ; id || true ; echo '--- env (head) ---' ; env | sort | head -n 50 || true ; echo '--- git status ---' ; git --no-pager status || true ; echo '--- df -h . ---' ; df -h .
  │ || true
  └ 1 line...

✗ Read shell output Waiting up to 2 seconds for command output
  └ Invalid shell ID: 0. Please supply a valid shell ID to read output from.

    <no active shell sessions>
```
Adding the interactive bash to the wrapper makes its `bash` resolve to the proper one

See github/copilot-cli#1428

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/509133
base-commit: fe164f78f77b12a03166f01f8e0ba546edcc886f
