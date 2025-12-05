From: "emaiax" <emaiax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] speedtest-ookla-exporter: init at 1.1.4 + nixos/prometheus-exporters: init speedtest-ookla-exporter
Date: Fri, 05 Dec 2025 03:03:21 +0000
Message-ID: <467982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467982
X-GitHub-Login: emaiax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR reintroduces the `prometheus-speedtest-ookla-exporter` package and NixOS module for configuring the Prometheus speedtest exporter, available as `services.prometheus.exporters.speedtest-ookla`. This enables monitoring of network speed metrics via Prometheus using the Ookla Speedtest CLI.

speedtest-exporter timeline:

- https://github.com/NixOS/nixpkgs/pull/203012, PR adding the previous speedtest-exporter
- https://github.com/NixOS/nixpkgs/issues/233062, discussions around changing the speedtest-exporter to [caarlos0/speedtest-exporter](https://github.com/caarlos0/speedtest-exporter), but closed as `not planned`
- https://github.com/NixOS/nixpkgs/pull/246320, package removal due to lack of maintainers

The [caarlos0/speedtest-exporter](https://github.com/caarlos0/speedtest-exporter) has been working for years without issues, so I think it's a solid option to bring this exporter back. This exporter requires [pkgs/by-name/oo/ookla-speedtest](https://github.com/NixOS/nixpkgs/blob/7905606cfa51a1815787377b9cb04291e87ebcb4/pkgs/by-name/oo/ookla-speedtest/package.nix) to be available in runtime; however, speedtest-cli is proprietary software.

**Naming note:** this was originally named `prometheus-speedtest-exporter` / `services.prometheus.exporters.speedtest`, but those names collided with a different, already-merged exporter ([podocarp/speedtest_exporter](https://github.com/podocarp/speedtest_exporter)) using the same attribute and option names. Renamed to `speedtest-ookla` to disambiguate, following the `<generic>-<distinguisher>` convention already used by `junos-czerwonk`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/467982
base-commit: 3431bb1194dd3c1a78b1f4d23cd3068ef83c5aef
