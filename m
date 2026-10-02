From: "ferris-qq" <ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] switch-to-configuration-ng: stop masked user units, don't restart them
Date: Fri, 02 Oct 2026 15:07:04 +0000
Message-ID: <569481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569481
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Masking a running user unit that is not loaded from `/etc`, for example with `systemd.user.services.foo.enable = false` for a unit that a package ships in `share/systemd/user`, makes the switch fail with exit code 4:
```
restarting (post-activation) the following user units: foo.service
Failed to restart user unit foo.service: Unit foo.service is masked.
warning: user activation for alice failed
```
I ran into this when I masked two Plasma user units that were running (`kunifiedpush-distributor` and `plasma-gmenudbusmenuproxy`). The rest of the switch was activated, and `systemctl --user stop` finished the job by hand.

The cause is in the user-unit migration added in #507588. It picks units that run from outside `/etc/systemd/user` and that the new generation defines there, and it checks this with `Path::exists()`. That follows the link, so a mask (a link to `/dev/null`) counts as a definition to migrate to. After the reload the masked unit reports a `FragmentPath` in `/etc`, and parsing `/dev/null` gives no `X-*` directives, so the second pass restarts it. A unit that the previous manager already stopped is started instead, which fails the same way.

With this PR a mask is not a definition to migrate to:

- A unit running from a lower-priority search-path entry (`$XDG_DATA_DIRS`, `$XDG_DATA_HOME`, …) is stopped in the first pass, before the reload, like a unit removed from `/etc`. Its `ExecStop` still runs, and `X-StopOnRemoval=false` keeps it running.
- A unit shadowed by `~/.config` whose copy the per-user activation removes (home-manager/sd-switch) is stopped in the second pass if it still runs, and left alone if the previous manager already stopped it. Its `ExecStop` does not run here, because its definition is gone by then.

The candidate selection still skips entries it cannot read, as `exists()` did, now with a debug message.

The switch test (part `user`) gets four cases: a unit from `~/.local/share/systemd/user` that gets masked (stopped in the first pass, `ExecStop` ran, a second switch leaves it alone), the same with `X-StopOnRemoval=false` (keeps running, masked), and a `~/.config` copy that a fake sd-switch removes, once stopping the unit (nothing to do) and once leaving it running (stopped after activation).

Checked locally on x86_64-linux:
- Without the fix, on e158d9ed: the data-dir case and both `~/.config` cases fail with `Failed to restart user unit masked.service: Unit masked.service is masked.` (`Failed to start …` where the unit was already stopped), then `warning: user activation for usertest failed`.
- With the fix, on e158d9ed: `nixosTests.switchTest-user` passes, and so does every test in `switch-to-configuration-ng.tests` (`switchTest`, `switchTest-basics`, `switchTest-units`, `switchTest-user`, `activation-template-dropin`). clippy has no warnings, `cargo test` passes and rustfmt is clean.
- On this branch, rebased onto master c677f58e72d7 with both files unchanged: all five tests in `switch-to-configuration-ng.tests` pass again, clippy has no warnings and `cargo test` passes.
- `nix-build ci -A fmt.check` passes, 0 files changed.

cc @r-vdp

Disclosure: written, tested and drafted with help from Claude Code (Claude Opus 5.5).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/569481
base-commit: ea728752c1183f6d6da5223b598e3ae827e5b59d
