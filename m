From: "shgew" <shgew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] prometheus-paperless-exporter: init at 0.0.10
Date: Tue, 03 Nov 2026 00:01:39 +0000
Message-ID: <582477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582477
X-GitHub-Login: shgew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[prometheus-paperless-exporter](https://github.com/hansmi/prometheus-paperless-exporter) exports [Paperless-ngx](https://docs.paperless-ngx.com/) document, tag, task and status metrics to Prometheus.

Version, revision and branch are stamped through `github.com/prometheus/common/version`, as upstream's GoReleaser config does. Upstream has no `--version` flag, so there is no `versionCheckHook`. The test suite runs in `checkPhase`; it uses fake clients and a local `httptest` server, no network.

## Testing

- Built on x86_64-linux; the test suite passes.
- Built on aarch64-darwin (unsandboxed); the test suite passes.
- Started it against an unreachable Paperless URL: it listens on `--web.listen-address` and reports the collection error on `/metrics`.
- The same source and hashes scrape my Paperless-ngx instance on an x86_64-linux server.
- `ci/nixpkgs-vet.sh master` passes.

`meta.platforms` is `unix` because this is a pure Go program with Linux and macOS upstream release targets; I built it on x86_64-linux and aarch64-darwin.

I packaged this with oh-my-pi (Claude Opus 5.5 orchestrating GPT-6.1), which also ran the builds and smoke tests above. It stays a draft until I've reviewed the recipe and tested it myself.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/582477
base-commit: d2507f2edaf5a4ba9909656aba343873a137f0c0
