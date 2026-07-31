From: "jakob1379" <jakob1379@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] t3code: 0.0.30 -> 0.0.31
Date: Fri, 31 Jul 2026 08:26:13 +0000
Message-ID: <547678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547678
X-GitHub-Login: jakob1379
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pingdotgg/t3code/releases/tag/v0.0.31
https://github.com/pingdotgg/t3code/compare/v0.0.30...v0.0.31

Routine version bump, plus one packaging change that 0.0.31 makes necessary.

### `enableResourceMonitor`

0.0.31 introduces a native resource diagnostics sidecar written in Rust ([`native/resource-monitor`](https://github.com/pingdotgg/t3code/tree/v0.0.31/native/resource-monitor), upstream PR [#2679](https://github.com/pingdotgg/t3code/pull/2679)). Upstream builds it only in their electron-builder pipeline (`scripts/build-desktop-artifact.ts` shells out to `cargo build`), **not** in the `build:desktop` script this derivation runs, so a plain version bump would ship without it and the server would report resource telemetry as permanently `unavailable`.

It is built as a separate derivation (`resource-monitor.nix`) and the wrapper points at it via `T3CODE_RESOURCE_MONITOR_PATH`, which the server checks ahead of every bundled location ([`ResourceMonitorBinary.ts#L149-L152`](https://github.com/pingdotgg/t3code/blob/v0.0.31/apps/server/src/resourceTelemetry/ResourceMonitorBinary.ts#L149-L152)). That covers both entry points: `t3` directly, and `t3code-desktop`, whose spawned server child inherits the environment. No changes to the `installPhase` were needed.

Enabled by default, to match what upstream ships in official releases; set `enableResourceMonitor = false` to skip the Rust build entirely. The sidecar derivation inherits `version` and `src` from `t3code-unwrapped`, so future bumps stay a single-file change and only `cargoHash` needs separate attention (and only when the crate's dependencies move).

`postBuild` in the wrapper now accumulates its arguments into one list rather than being gated on `runtimePackages != [ ]`, so the environment variable is still set when every `enable*` tool flag is turned off.

### Smoke test

Built with `sandbox = true`.
```console
$ nix-build -A t3code && ./result/bin/t3 --version
t3 v0.0.31

# the sidecar is wired into both wrappers
$ strings ./result/bin/t3 ./result/bin/t3code-desktop | grep -c T3CODE_RESOURCE_MONITOR_PATH
2

# it runs and reports its capability set on stdout
$ $(strings ./result/bin/t3 | grep -oE '/nix/store/\S+/bin/t3-resource-monitor' | head -1)
{"version":2,"type":"hello","sidecarVersion":"0.1.0","platform":"linux","arch":"x86_64","capabilities":{"cumulativeCpuTime":true,"currentCpuPercent":true,"residentMemory":true,"virtualMemory":true,"ioBytes":true,"processStartTime":true,"processTree":true}}

# end to end: the server spawns it from the store path
$ ./result/bin/t3 --port 45711 --host 127.0.0.1 & sleep 15; pgrep -af t3-resource-monitor
… /nix/store/…-t3code-resource-monitor-0.0.31/bin/t3-resource-monitor

# opt-out drops the variable and keeps the PATH wrapping intact
$ nix-build -E 'with import ./. {}; t3code.override { enableResourceMonitor = false; }'
$ strings ./result/bin/t3 | grep -c T3CODE_RESOURCE_MONITOR_PATH
0
```
Desktop entry, icons, and bash/zsh/fish completions are all still installed.

### Notes

- Nothing else in the release needed packaging changes: `apps/web/vite.config.ts`, `scripts/update-release-package-versions.ts`, the `pnpmWorkspaces` members and `assets/prod/*` are all untouched upstream, and electron (41), Node, and pnpm are unchanged. The only lockfile movement is `@pierre/diffs` 1.3.0-beta.5 → 1.3.0-beta.10.
- Leaf package, nothing in Nixpkgs depends on `t3code`.
- Not verified: aarch64-darwin (`sysinfo` 0.39 needs no additional inputs with apple-sdk-in-stdenv, but I have no Darwin machine to confirm on), and I did not launch the `t3code-desktop` GUI. Its wrapper and the server child it spawns are verified, but not the window itself.

cc @iamanaws @qweered

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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

*Disclosure: this pull request was prepared with Claude Code (claude-opus-5)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/547678
base-commit: f15cdb1358b723d1626025bc811f78199813b8d0
