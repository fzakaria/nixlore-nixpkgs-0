From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nordvpn: add meshnet support
Date: Sat, 19 Sep 2026 00:17:35 +0000
Message-ID: <564752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564752
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream sources: [nordvpn-linux 5.4.0], [libtelio 6.2.4], [libdrop 9.0.0].

## Background

The `nordvpn` package and module were originally written by `different-error`, whose GitHub account is currently suspended (a suspension they dispute). I ([@novalkun](https://github.com/novalkun)) took over maintainership at 5.4.0 and am picking up meshnet as unfinished work flagged from the module's first commit. This PR uses techniques from `different-error`'s parallel implementation, credited via `Co-authored-by`.

## Changes

- Add top-level `libtelio` and `libdrop` packages, built from source with Rust tests enabled. Their versions track `nordvpn-linux`'s `lib-versions.env`; automatic independent updates are disabled.
- Build `nordvpn-linux` with the public/FOSS `telio`, `drop`, and `cdnrc` Go tags, and install `cmd/fileshare` as `nordfileshare`.
- Add a `--hosts-readonly` flag backed by `NoopHostsSetter`, so the daemon leaves `/etc/hosts` unchanged. Peer hostnames do not resolve; use meshnet IP addresses instead. The upstream submission and previously reported rejection are documented in [the review thread].
- Give the `norduserd` and fileshare sockets group `nordvpn` and mode `0660`, allowing the unprivileged main daemon to communicate across users. Start the `norduserd` user service only for members of the configured group, since non-members cannot assign their socket to that group. Custom groups remain supported.
- Add `CAP_NET_RAW` for libtelio's ping support and trust the `nordlynx` firewall interface.
- Set `main.RemotePath=/apps/linux/config` to match upstream's documented production configuration; otherwise remote configuration downloads use the wrong CDN path.
- Use `LD_LIBRARY_PATH` wrappers because adding an RPATH with `patchelf` corrupts these Go binaries' ELF layout.
- Run the DNS package tests, including the read-only hosts setter. Exclude only `TestDiscoverNameserverIp` from that package because the build sandbox has no default gateway.
- Extend the VM test with non-member service checks and explicit fileshare startup/socket assertions, and add a NixOS release note.

Live testing previously caught `cargo test` overwriting the release `libtelio.so` with a mock-adapter variant despite successful builds and VM tests. The package snapshots the production shared object before `checkPhase` and installs that snapshot.

This PR remains independent of [the hardening PR]. NordWhisper remains unsupported because it requires the proprietary `quench` library; the proprietary `moose` tag is also excluded.

## How to test

Enable `services.nordvpn.enable = true;`, add the testing user to the `nordvpn` group, and set `networking.firewall.checkReversePath = "loose";` when using the firewall. Build against this PR with:

```sh
nixos-rebuild build-vm \
  -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/refs/pull/564752/head.tar.gz \
  -I nixos-config=./configuration.nix
```

Inside the VM, check `nordvpn status`. A real NordVPN account is required for `nordvpn login` and `nordvpn set meshnet on`; use `nordvpn mesh peer list` and `nordvpn fileshare list` to inspect the services.

## AI disclosure

Originally prepared with Claude Code (Claude Sonnet 5 / `claude-sonnet-5`), then reviewed and revised with OpenCode using GPT-6.1 Sol (`openai/gpt-6.1-sol`). AI assistance covered code and test changes, review, commit messages, and this description. Build and VM checks and live-test commands were executed through OpenCode; I performed the privileged activation and restoration of test configurations on my hardware. Relevant commits carry `Assisted-by:` trailers, and `different-error`'s work retains `Co-authored-by:` attribution.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.

## Testing performed locally

- Built `nordvpn.cli` on `x86_64-linux`, including the `libdrop` and `libtelio` Rust test suites and Go tests with the meshnet/fileshare build tags. The DNS package tests pass with the gateway-dependent discovery test excluded.
- Ran `nixosTests.nordvpn`: all five scenarios pass, covering the disabled module and four user/group combinations. Tests check trusted interfaces, socket ownership/mode, the expected fileshare exit code when meshnet is disabled, and that non-members are skipped without socket creation or restarts while authorized users continue to work.
- Reproduced the non-member `chown` failure in a separate VM with `ConditionGroup` disabled, then verified the condition avoids it in all four user/group scenarios.
- Ran the repository formatter with `--fail-on-change` on the changed files: zero changes. `git diff --check` passes.
- Live-tested on an `x86_64-linux` NixOS 26.05 host with only the NordVPN module/package replaced: the native adapter creates `nordlynx`, connects to a DERP relay, and survives two additional off/on cycles. `/etc/hosts` stays byte-identical throughout.
- Verified both user sockets have group `nordvpn` and mode `0660`, the fileshare socket is listening, and `nordvpn fileshare list` successfully queries the daemon. No peers were registered, so peer-to-peer traffic and actual file transfers were not tested.
- Disabled meshnet and restored the original system generation. Confirmed the original package is active, `nordvpn mesh` and `nordfileshare` are unavailable again, no `nordlynx` interface or fileshare process/listener remains, and HTTPS access works.

The [previous nixpkgs-review report] built the earlier HEAD on `x86_64-linux` and `aarch64-linux`. This revision was tested locally on `x86_64-linux`; I have not run `nixpkgs-review` myself.

[nordvpn-linux 5.4.0]: https://github.com/NordSecurity/nordvpn-linux/releases/tag/5.4.0
[libtelio 6.2.4]: https://github.com/NordSecurity/libtelio/releases/tag/v6.2.4
[libdrop 9.0.0]: https://github.com/NordSecurity/libdrop/releases/tag/v9.0.0
[the review thread]: https://github.com/NixOS/nixpkgs/pull/564752#discussion_r4175182796
[the hardening PR]: https://github.com/NixOS/nixpkgs/pull/568291
[previous nixpkgs-review report]: https://github.com/NixOS/nixpkgs/pull/564752#issuecomment-6121649063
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
GitHub: https://github.com/NixOS/nixpkgs/pull/564752
base-commit: 5dc9790b3874d2828a802ec3fa64e5ff69565187
