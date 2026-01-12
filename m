From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] NixOS: Systemd unit-linking script rewrite for 60x speedups
Date: Mon, 12 Jan 2026 18:29:43 +0000
Message-ID: <479442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479442
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The systemd unit linking script has been a thorn in my side
for a while now. It has to be rebuilt every single time any
unit dependency in a system closure changes, and due to the
multiple for-loops, we’d see multi-second build times that
were essentially caused by spawning thousands of ln/cp/etc
processes one after the other.

An example from a server (small-ish deployment) configuration:

building '/nix/store/2lz2v7dfqvc6azih4ppriv0b40c6gwif-system-units-bash-legacy.drv'...
Built system-units with bash in 2788ms
building '/nix/store/r4xqf8g4aikg2ihr0psvnwa6kj1nzci4-user-units-bash-legacy.drv'...
Built user-units with bash in 193ms
building '/nix/store/qir3gc3la4fndpi45c226q9ysl5qs28v-system-units-go-ng.drv'...
Built system-units with Go in 79ms (consider enabling systemd.unitGenerator.useGoImpl)
building '/nix/store/fah3ipi5iwd44fj5q1ypm3r8zd94mcc9-user-units-go-ng.drv'...
Built user-units with Go in 18ms (consider enabling systemd.unitGenerator.useGoImpl)

As you can see the new scripts take 30–60 times less time to run
and are for all intents and purposes is instant, even without
and paralellization. This speedup is purely from replacing
`exec` with direct syscalls.

The default configuration after this change is optimized
for debugging the new implementation, it will run both
the bash and the go version and compare their outputs.
In case something is different, it displays a warning and
asks the user to open a new issue with the verbose output.
By default, the old bash script output is used.

There is a new option `systemd.unitGenerator.useGoImpl`
which, when enabled, does not run the old bash scripts
anymore and will give the speedup. This should be flipped
in future versions of nixos, and the bash implementation
dropped.

Further advantages of the new script is exhaustive error
handling, and a verbose debugging mode that can be enabled
with `systemd.unitGenerator.debug = true;`.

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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/479442
base-commit: 184ca6e55f54c1d947dd12dad3d5df14fae4c125
