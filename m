From: "ELHart05" <ELHart05@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] goldilocks: init at 4.15.1
Date: Fri, 26 Jun 2026 22:20:46 +0000
Message-ID: <535835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535835
X-GitHub-Login: ELHart05
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds goldilocks, a tool from Fairwinds that helps you right-size Kubernetes
workloads (https://goldilocks.docs.fairwinds.com/). It runs the
VerticalPodAutoscaler in recommendation mode and shows a dashboard with
suggested CPU and memory requests and limits, so you have a real starting point
instead of guessing. It's a single Go binary, packaged with buildGoModule. I'm
adding myself as the maintainer.

Fairwinds' other tools are already here (kubernetes-polaris, pluto, nova), and
goldilocks was the one still missing, so I followed the same convention they
use.

The upstream test suite runs in the sandbox without needing a cluster, so I left
the checks enabled. versionCheckHook is pointed at the `version` subcommand,
since the root command doesn't take a `--version` flag.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests).
  - [ ] [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at `passthru.tests`.
  - [ ] Tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test) for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage).
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).

Notes on the boxes: built locally on x86_64-linux and ran the binary
(`goldilocks version` prints `Version:4.15.1 Commit:n/a`, `goldilocks --help`
works); the full upstream test suite also runs during the build. The other
platforms are covered by CI rather than a local build. No NixOS module, so no
release-note entry.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/535835
base-commit: dad3615ed04f554c9fdb08a0a87295c9ceb30aaf
