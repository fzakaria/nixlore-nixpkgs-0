From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vuls: build with `GOEXPERIMENT=jsonv2`
Date: Sun, 25 Oct 2026 14:58:40 +0000
Message-ID: <578831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578831
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`vuls` in the binary cache contains only `bin/trivy-to-vuls`. `cmd/vuls` imports the vendored `github.com/aquasecurity/trivy` 0.74, which imports `encoding/json/v2`. Go 1.26 has this package only with `GOEXPERIMENT=jsonv2`. Without it, `buildGoModule` skips `cmd/vuls` and does not show an error.

Changes:

- Set `GOEXPERIMENT=jsonv2`. Upstream also builds with this setting.
- Build with `buildGo126Module`, because trivy 0.74 uses the Go 1.26 API of `encoding/json/v2`.
- Exclude `cmd/scanner`. It imports trivy, thus it builds only with `GOEXPERIMENT`. Upstream builds it with the `scanner` build tag as `vuls-scanner`.
- Skip `TestAnalyzeLibrary_PomOnline`, because it needs network access. The `scanner` package imports trivy, thus its tests run only with `GOEXPERIMENT`.

Testing on x86_64-linux: `vuls` builds, `bin` contains `trivy-to-vuls` and `vuls`, and `vuls help` shows the subcommands.

https://github.com/NixOS/nixpkgs/pull/578530 makes `buildGoModule` fail if a transitive import has no Go files for the host platform. Merge this PR before it, or the build of `vuls` fails.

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

Assisted-by: Claude:claude-opus-5-5

https://claude.ai/code/session_015HBu8nx6hF1s4JaR6hhLHk

---
GitHub: https://github.com/NixOS/nixpkgs/pull/578831
base-commit: cf84dfb019c0bbf9dde65d1a500d92c8ad1d0d00
