From: "ncaq" <ncaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/opentelemetry-collector: correct docs on validating env references
Date: Sat, 28 Nov 2026 02:14:30 +0000
Message-ID: <594427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594427
X-GitHub-Login: ncaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The release note and the `validateConfigOverrides` description added in #559055 say that configurations referencing `${env:VAR}` fail to build once `validateConfigFile` is enabled, in the same way as `${file:/path}`.

That is not the case.
`otelcol validate` fails on `${file:/path}` because the file does not exist in the build sandbox, but an unset environment variable resolves to an empty string instead of an error.
A `${env:VAR}` reference therefore only fails validation where the component rejects an empty value, such as the endpoint of an exporter.

I noticed this while preparing my configuration for 26.11.
It passes secrets to a Prometheus scrape config and to an OTLP exporter header through `${env:VAR}` and an `EnvironmentFile`.
Going by the release note I expected it to stop building, but it builds on `nixos-26.11` (otelcol 0.155.0) with validation enabled and without any `validateConfigOverrides`.

This PR rewords the release note and the option description accordingly.
It also adds two cases to `nixosTests.opentelemetry-collector-validate` that pin the behavior down:

- a header value read from the environment validates without any override
- an endpoint read from the environment fails validation

The test passes on master (otelcol 0.166.0).

Since the release note is part of the 26.11 manual, could someone add the `backport release-26.11` label?

cc @mmanciop as the author of #559055.

This description and the commit were written with the help of Claude Code (Claude Fable 5.2).
I reviewed the changes and ran the test myself.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux (`nixosTests.opentelemetry-collector-validate` only, through binfmt emulation)
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests]: `nixosTests.opentelemetry-collector-validate` and `nixosTests.opentelemetry-collector`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
  - [x] Built the NixOS manual with `nix-build nixos/release.nix -A manualHTML.x86_64-linux`.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant. This corrects the existing 26.11 entry.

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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/594427
base-commit: d8b8a6de1fab544cd5e31a8b01558aff71cba89b
