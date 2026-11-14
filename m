From: "r33drichards" <r33drichards@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sbclPackages.zeromq: fix missing native dependency
Date: Sat, 14 Nov 2026 03:50:15 +0000
Message-ID: <587951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587951
X-GitHub-Login: r33drichards
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix `sbclPackages.zeromq` failing to load `libzmq` by adding the native ZeroMQ dependency. `nativeLibs` makes the shared library available to CFFI, and `nativeBuildInputs` provides the headers needed by CFFI grovelling.

Found through the [Nixpkgs failure dashboard](https://nfd.1l.is/?selected=sbclPackages.zeromq) during the Hydra Zero build hackathon.

Validation:
- Reproduced the unpatched failure on aarch64-linux: `Unable to load any of the alternatives: ("libzmq.so.0.0.0" "libzmq.so")`.
- `nix-build -A sbclPackages.zeromq --argstr system aarch64-linux --no-out-link` passes using the configured Linux builder.
- `nix-build -A sbclPackages.zeromq --no-out-link` passes on aarch64-darwin.
- `git diff --check` passes.

AI assistance: OpenAI Codex (GPT-6) assisted with diagnosis, the change, validation, and this PR description.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Ran nixpkgs-review.
  - [ ] Package tests at `passthru.tests`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587951
base-commit: 33e6f6483a77a2f058a2e850e20370df14a7cf0b
