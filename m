From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] harbor-cad, harbor-cad-mcp: init at 0.1.0
Date: Mon, 26 Oct 2026 15:40:16 +0000
Message-ID: <579281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579281
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds two packages:

- `harbor-cad`: a local-first Rust CLI and worker for scientific CAD jobs, with explicit qualification gates. Homepage: https://github.com/caniko/harbor-cad
- `harbor-cad-mcp`: a narrow Python MCP server that talks to the worker's Unix socket. It is built from the same source tree (`python/`).

This PR packages only the CPU analytical-reference workflow. Native CPU/HIP stages need systemd job services and pinned runtimes, so they are not wired here. The ParaView render path will follow once #578880 (`paraview-headless`) lands.

Tests:
- `harbor-cad.tests.ci-reference` runs `doctor` and `schema`. It then takes the analytical reference through `case init` → `case plan` → `job submit` → `succeeded` on a foreground CI-profile worker. The sandbox has no systemd, and the test needs none.
- `harbor-cad-mcp` check phase runs upstream's `tests/test_protocol.py`, which includes driving the installed `harbor-cad-mcp` through a real stdio MCP client against a CI-profile worker.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/579281
base-commit: 9efb001ca77459072832ddf26b31e36ea7c6fe46
