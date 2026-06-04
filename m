From: "phibkro" <phibkro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ollama: 0.30.4 -> 0.30.5
Date: Thu, 04 Jun 2026 22:07:16 +0000
Message-ID: <528150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528150
X-GitHub-Login: phibkro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Upstream patch release; notably fixes a divide-by-zero crash in `gemma4:12b`. Bumps the vendored llama.cpp pin `b9493 → b9509` to match upstream's `LLAMA_CPP_VERSION`. `go.mod` / `go.sum` unchanged → `vendorHash` stays.

Changelog: https://github.com/ollama/ollama/releases/tag/v0.30.5

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is `sandbox = true` set in `nix.conf`? N/A
- Tested, as applicable:
  - [ ] [NixOS test(s)](https://github.com/NixOS/nixpkgs/blob/master/doc/contributing/testing.md#integration-tests) (deferred to ofborg)
  - [x] Tested basic functionality of all binary files: `ollama --version` → `0.30.5` on both `ollama-cuda` and `ollama-vulkan` builds; service running live on x86_64-linux with `gemma4:12b` loaded.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking. — N/A (patch release)
- NixOS Release Notes
  - [ ] Module addition: N/A
  - [ ] Module update: N/A
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

## Local verification

- `nix-build -A ollama-cuda` → `/nix/store/pcrs43cbxla8k3pmyd1hzl7acdbivg99-ollama-0.30.5` ✓
- `nix-build -A ollama-vulkan` → `/nix/store/a207wrwymkcwr0mvwri55s3fq83j9y9c-ollama-0.30.5` ✓
- Live on workstation via runtime systemd drop-in; pulled `gemma4:12b` and confirmed it loads without the v0.30.4 floating-point crash.

Backport candidate for `release-26.05` — patch release fixing a user-visible crash. Will label after merge.

cc @prusnak

---
GitHub: https://github.com/NixOS/nixpkgs/pull/528150
base-commit: e517576c9a1f4365b63955913b1bdc505d91e1d4
