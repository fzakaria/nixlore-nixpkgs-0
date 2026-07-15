From: "jtrrll" <jtrrll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/test-driver: use timedelta for timeouts and durations
Date: Wed, 15 Jul 2026 21:31:22 +0000
Message-ID: <542374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542374
X-GitHub-Login: jtrrll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Python test driver library heavily utilizes timeouts, intervals, and durations encoded as integers and floats. Sometimes variables/fields have descriptive names like `seconds_interval`, but other times they are too vague for a user to determine what units to use (see the various `timeout` parameters).

This change encodes the units in the value instead of the variable name by replacing all of the `int` and `float` duration parameters with [`datetime.timedelta`](https://docs.python.org/3/library/datetime.html#timedelta-objects) for all timeouts, intervals, and durations in the testing library. This will allow consumers of the testing library to be more explicit about what units they intend to use when setting timers. Subjectively, it's also easier to read `timeout = dt.timedelta(minutes=5)` instead of `timeout_secs = 300`.

To avoid updating a large number of tests, this change also introduces a backward-compatible duration type at the public API boundary: `Duration = dt.timedelta | int | float`. This way, new tests can use `dt.timedelta` directly and old tests can continue passing `int` and `float` values to represent seconds.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/542374
base-commit: 378baf16d1584d274f6b9d5f79ce60de97497ab5
