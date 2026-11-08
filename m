From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] switch-to-configuration-ng: don't abort on EPIPE on stdout/stderr
Date: Sun, 08 Nov 2026 15:40:48 +0000
Message-ID: <584979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584979
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WIP: pending manual review by the author before marking ready.

When switch-to-configuration runs with its output connected to a pipe that goes away (e.g. `systemd-run --pipe` over an SSH session that is interrupted, as used by nixos-rebuild-ng on systemd < 261 and by other deploy tools), every write to stderr fails with EPIPE. `eprintln!` panics on write errors, so the next status message aborts the switch with exit code 101, typically between the stop and start phases, leaving stopped units (often networking) down. Downstream report: https://git.clan.lol/clan/clan-core/issues/8245

Changes:
- Print status messages through `eprintln_lossy!`, which ignores write errors and preserves errno, so `die()` keeps its errno-derived exit code.
- Ignore SIGPIPE in spawned children (activation script, bootloader installer, pre-switch check, ...) before exec. The perl implementation set `$SIG{PIPE} = "IGNORE"`, which all children inherited; the Rust port replaced it with a no-op handler, which is reset on exec (and std resets SIGPIPE to SIG_DFL in children anyway), so the activation script got killed by SIGPIPE on its first write to a closed pipe. **This applies to every child on every run**, restoring the perl behaviour: e.g. the producer in a `cmd | head` pipeline inside an activation snippet now gets EPIPE (and may print "Broken pipe") instead of being killed silently.
- Drop the no-op SIGPIPE handler in the parent; the Rust runtime already ignores SIGPIPE.
- `clippy.toml` disallows the std print macros and `Command::new`, so new call sites can't reintroduce the problem (`cargo clippy -Dwarnings` already runs in `preCheck`).

**Behaviour with a closed output pipe:** the switch now runs to the end (units are started again), but still exits **2**: the activation script's writes fail, which trips its error trap. Callers will see the switch as failed even though the system is switched.

Exit codes of the binary with stdout/stderr on a closed pipe (run without args / in user-switch mode with a wrong parent exe, i.e. `die()`):

| | usage, open | usage, closed | `die()`, open | `die()`, closed |
|---|---|---|---|---|
| before | 1 | 101 | 22 | 101 |
| after | 1 | 1 | 22 | 22 |

Regression test: new `closed output pipe` subtest in `switchTest-basics` (second commit). It runs `switch-to-configuration test` with stdout/stderr on a FIFO whose only reader is closed beforehand, then asserts exit code 2, the activation-script marker and the newly added unit being active. Results:
- unpatched stc-ng (727ca50ce): fails, `expected exit code 2, got 101`
- this patch without the child SIGPIPE change: fails, activation-script marker missing (bash killed by SIGPIPE)
- this PR: passes

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

Tested: `nix-build -A switch-to-configuration-ng` (incl. cargo test + clippy), `cargo fmt --check`, `nixfmt --check`, `nixosTests.switchTest-basics`; the clippy guard was checked to reject a temporarily added `eprintln!` and `Command::new`. The other `switchTest-*` parts and `activation-template-dropin` passed on the first revision of the patch.

AI disclosure: the patch, commit messages and this description were produced with omp (Claude Opus 5.5) and reviewed by two further Claude agents; the commits carry an `Assisted-by:` trailer. Human review by the author is pending, hence draft.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/584979
base-commit: 5e6fbb384b694837c762676ff4e299d545f3948c
