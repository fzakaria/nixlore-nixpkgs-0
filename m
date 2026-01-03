From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] probe-rs-tools: add udev rules
Date: Sat, 03 Jan 2026 23:16:32 +0000
Message-ID: <476735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476735
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Without udev rules, trying to flash an esp32-c3 fail:
```
$ probe-rs list
The following debug probes were found:
[0]: ESP JTAG -- 303a:1001:60:55:F9:BC:45:2C (EspJtag)

$ cargo embed
    Finished `dev` profile [optimized + debuginfo] target(s) in 0.15s
      Profile default
       Target something/target/riscv32imc-unknown-none-elf/debug/something
 WARN probe_rs::probe::list::linux: The 'plugdev' group does not exist.
 WARN probe_rs::probe::list::linux: On how to create it, read more under https://probe.rs/docs/getting-started/probe-setup/
 WARN probe_rs::probe::list::linux: There seems no probe-rs rule to be installed.
 WARN probe_rs::probe::list::linux: Read more under https://probe.rs/docs/getting-started/probe-setup/
 WARN probe_rs::probe::list::linux: If you manage your rules differently, put an empty rule file with 'probe-rs' in the name in /etc/udev/rules.d.
       Error Failed to open the debug probe.
             
             Caused by:
                 0: The debug probe could not be created.
                 1: A USB error occurred.
                 2: Permission denied (os error 13)
```
With this PR:
```
$ cargo embed
    Finished `dev` profile [optimized + debuginfo] target(s) in 1.30s
      Profile default
       Target something/target/riscv32imc-unknown-none-elf/debug/something
      Erasing ✔ 100% [####################] 896.00 KiB @ 223.50 KiB/s (took 4s)
  Programming ✔ 100% [####################] 420.02 KiB @  64.94 KiB/s (took 6s)                                             Finished in 10.50s
        Done processing config profile default
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/476735
base-commit: a975078c233b75f5f08b8a806de3c0052679c071
