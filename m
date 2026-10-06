From: "jtrv" <jtrv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/espanso: order service after graphical-session.target
Date: Tue, 06 Oct 2026 05:34:29 +0000
Message-ID: <570772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570772
X-GitHub-Login: jtrv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up to #463783, which moved espanso to `graphical-session.target` to fix #463578 but added no ordering.

#463783 moved the unit from default.target to graphical-session.target to
stop espanso racing the compositor, but set only wantedBy. That is not an
ordering dependency. Per systemd.target(5) a target complements its
Wants= with After=, so espanso instead gained an implicit
Before=graphical-session.target and is started as a prerequisite *of* the
target rather than a consumer of it:

    $ systemctl --user show espanso -p Before
    Before=shutdown.target graphical-session.target

The same man page prescribes the fix:

    Note that the reverse is not true. For example, defining
    Wants=that.target in some.service will not automatically add the
    After=that.target ordering dependency for some.service. Instead,
    some.service should use the primary synchronization function of target
    type units, by setting a specific After=that.target or
    Before=that.target ordering dependency in its .service unit file.

The move to graphical-session.target narrowed the race window enough to
fix the common case, but did not remove it. It still reproduces on
compositors that run as a Type=notify unit ordered Before= the target,
where the compositor and the target come up concurrently, so espanso can
still win the race and panic:

    [worker] [ERROR] thread 'detect thread' panicked at 'called
    `Result::unwrap()` on an `Err` value: NoCompositor':
    espanso-detect/src/evdev/sync/wayland.rs:42

Restart=on-failure does not paper over it. espanso is started 1.6-3.4s
before the compositor binds its socket, and with the default RestartSec
and StartLimitBurst all five restarts are spent within ~2s, so the unit
regularly reaches start-limit-hit before the socket ever appears. This
does not require slow hardware: it reproduces on a boot where the
compositor went from launch to bound socket in 0.92s.

An explicit After= suppresses the implicit ordering and holds the daemon
until the compositor is actually up. PartOf= additionally stops espanso
with the session instead of leaving it behind.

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

AI disclosure: this change was found and written with Claude Code (Claude Opus 5.5). I reviewed the diff, built the generated unit on x86_64-linux (`After=`/`PartOf=`/`WantedBy=graphical-session.target`) and have run the same two settings as a local override on my own NixOS machine.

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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/570772
base-commit: 18f77f1813818b08c7e704a97f7abac40f43c977
