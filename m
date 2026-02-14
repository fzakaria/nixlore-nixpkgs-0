From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Systemd componentization
Date: Sat, 14 Feb 2026 14:51:46 +0000
Message-ID: <490412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490412
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is another attempt at cleaving systemd into smaller outputs. (Prior art: #99382, #264163.)

There are two main thrusts here (they could go in separate PRs if needed, but bundling them is convenient given how much overhead there is for building a PR on staging):
  * Rationalize the systemd/systemdLibs/systemdMinimal situation, so that we can eliminate duplicate copies of systemd floating around in a closure. At present, systemdLibs is a systemdMinimal-configured build of just libsystemd.so and libudev.so, but then the main systemd derivation also contains copies of those libraries, and both derivations can be taken as dependencies of a closure; furthermore, the flags disabled in systemdMinimal may result in different behavior between the two copies of the libraries. In this new approach, the libraries remain a separate derivation, but it is exposed as if it were an output of the main systemd derivation, and the lib derivation is configured with the same flags as systemd when those flags would change the compiled result. The main systemd derivation verifies that, when it builds its copy of the libraries, the binaries match byte-for-byte with the previously-built libraries; and then the main systemd derivation deletes its copies to save a few kilobytes. The result is that almost all packages can simply take the one systemd package as a dependency, and the typical final system closure will have only one copy of the main systemd binaries and only one copy of libsystemd.so.
  * Separate leaf systemd features into their own (true) outputs. Since systemd is such a foundational package, it's expensive to have an overlay that reconfigures it without (e.g.) timesyncd. But the architecture of systemd is modular and many of these features can be isolated from the core, which promotes the feature from a package-level concern which causes downstream rebuilds to a system-level one which doesn't. I've only done timesyncd here, as a proof of concept (inspired by [a recent Discourse thread](https://discourse.nixos.org/t/why-are-we-using-systemd-timesyncd-by-default) proposing switching to chrony or something by default); if the general approach is green-lit, I plan on adding more.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/490412
base-commit: 8678145a6649f5768b26a17f149faa930212ba96
