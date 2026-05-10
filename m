From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] elk: 7.x -> 9.4.0 (elasticsearch, logstash, beats); drop journalbeat
Date: Sun, 10 May 2026 19:51:11 +0000
Message-ID: <518825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518825
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps the entire ELK stack from the EOL 7.17.x line to 9.4.0 and retargets the bare aliases (`elasticsearch`, `logstash`, `filebeat`, `metricbeat`, `heartbeat`, `auditbeat`, `packetbeat`) at the new major.

Closes #245430.

Disclaimer: I used a coding agent in the creation of this patch.

## Changes

- **elasticsearch 9.4.0** (`pkgs/servers/search/elasticsearch/9.x.nix`): binary tarball, four-arch (x86_64/aarch64 × linux/darwin), JDK 21 via `jre_headless`. Uses the `elasticsearch-env` injection approach instead of `wrapProgram` so `CliToolLauncher` is not broken by `$0` rename. Plugins updated accordingly; `repository-s3`, `repository-gcs`, `ingest-attachment` (merged into core in 8.x) and `search-guard` (no 9.x release) throw with a clear message.

- **logstash 9.4.0** (`pkgs/tools/misc/logstash/9.x.nix`): binary tarball, same four arches, `jre_headless` (JDK 21). OSS variant dropped — upstream no longer ships one.

- **beats 9.4.0** (`pkgs/misc/logging/beats/9.x.nix`): `buildGoModule` from the upstream monorepo tag `v9.4.0`. Ships `auditbeat`, `filebeat` (with `withjournald` build tag + systemd rpath), `heartbeat`, `metricbeat`, `packetbeat` (with `libpcap`).

- **journalbeat removed**: deprecated upstream in 7.15 and removed in 8.x. The NixOS module is replaced with a `mkRemovedOptionModule` shim pointing users at `services.filebeat` with the journald input.

- **Aliases**: throw aliases added for `elasticsearch7`, `logstash7`, `logstash7-oss`, `auditbeat7`, `filebeat7`, `heartbeat7`, `metricbeat7`, `packetbeat7`, `journalbeat`.

- **License**: `agpl3Only OR elastic20 OR sspl` (Elastic relicensed the stack starting in 8.16/9.0).

- **NixOS modules**: `services.filebeat`, `services.heartbeat`, `services.metricbeat` package examples updated to `*9`; module CLIs unchanged across major versions.

- **Integration test** (`nixosTests.elk.ELK-9`): renamed from `ELK-7`, uses bare `pkgs.elasticsearch/logstash/filebeat/metricbeat` aliases.

## Test plan

- [x] `nix-build -A elasticsearch`: builds, `result/bin/elasticsearch --version` reports 9.4.0
- [x] `nix-build -A logstash`: builds, `result/bin/logstash --version` reports 9.4.0
- [x] `nix-build -A filebeat -A metricbeat -A heartbeat -A auditbeat -A packetbeat`: all build
- [x] `nix-build -A logstash7 -A filebeat7 -A journalbeat`: all throw with alias messages
- [x] `NIXPKGS_ALLOW_UNFREE=1 nix-build -A nixosTests.elk.ELK-9`: integration test passes end-to-end
- [x] `nix-build -A elasticsearchPlugins.analysis-icu`: ES plugin side still builds
- `nix-instantiate --eval -A nixosTests.elk.ELK-7`: errors (renamed away)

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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/518825
base-commit: dabc529d15e213525fc4df4f5393b0572e390fbb
