From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gitlab-release-cli: fix test failing with Go 1.27's encoding/json
Date: Thu, 19 Nov 2026 20:17:52 +0000
Message-ID: <590577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590577
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a Hydra build failure.

With Go 1.27, encoding/json's v1 API is implemented on top of encoding/json/v2 (GOEXPERIMENT=jsonv2 is on by default). The v2 implementation builds UnmarshalTypeError messages from a JSON pointer path, so the error for an array of strings where links are expected went from

  json: cannot unmarshal string into Go value of type gitlab.Link

to

  json: cannot unmarshal string into .0 of type gitlab.Link

TestAssetMarshaller asserts on the exact old wording and therefore fails the checkPhase on Hydra (`does not contain "json: cannot unmarshal string into Go value of type gitlab.Link"`). Upstream is deprecated and has no newer release, so carry a patch that asserts only on the part of the message that is stable across both encoding/json implementations.

I considered upgrading `gitlab-release-cli` to a newer version, in case this is fixed upstream, but Nixpkgs already has the newest version. This package is actually deprecated; I plan to mark it as obsolete in a separate PR.

Assisted-by: DeepSeek 4.1 Flash on Neuralwatt

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/590577
base-commit: fcd3797e6934e2d1ab878d666e4f15c70e078891
