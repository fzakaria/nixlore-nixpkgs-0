From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [26.05] nixos/gotenberg: disable the OpenTelemetry exporters by default
Date: Sat, 24 Oct 2026 17:36:14 +0000
Message-ID: <578405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578405
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a backport: this only targets release-26.05, because master will not
need it once #578403 is merged.

Gotenberg up to 8.36 exports OpenTelemetry traces, metrics and logs to
`localhost:4318` by default. Without a collector there, the service logs
`Post "https://localhost:4318/v1/logs": ... connection refused` and similar
errors continuously (thousands per day on my host), burying real errors. The
official image turns all three exporters off
([build/Dockerfile#L207-L209](https://github.com/gotenberg/gotenberg/blob/v8.34.0/build/Dockerfile#L207-L209));
this does the same in the module. `OTEL_SDK_DISABLED=true` does not help,
Gotenberg ignores it. The values use `lib.mkDefault`, so setting e.g.
`systemd.services.gotenberg.environment.OTEL_TRACES_EXPORTER = "otlp";`
turns export back on.

Gotenberg 8.37.0 keeps every signal off unless its exporter is configured
([gotenberg/gotenberg#1643](https://github.com/gotenberg/gotenberg/issues/1643)).
Master is still on 8.36.0; #578403 updates it to 8.40.0, after which the
module change is not needed there.

Testing, on x86_64-linux with this commit on top of nixos-26.05 (da6dc0e7):
`nixosTests.gotenberg` passes and the VM log shows no OTLP export errors,
both on its own and together with #578404; without this change the same
test logs them within seconds of startup.

Disclosure: I used Claude Code (Claude Opus 5.5) to draft this change and
description; I reviewed both and tested the result.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/578405
base-commit: 2a47c1bc285c269cba421dd796c56850694f1bab
