From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] grist-core: fix file imports (plugins/ dir, gVisor uid)
Date: Wed, 30 Sep 2026 01:04:37 +0000
Message-ID: <568446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568446
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Fixes file imports (xlsx/csv/json) with `services.grist`, see #568407.

- `grist-core: install plugins directory`: `plugins/core/manifest.yml` registers the built-in parsers; without it every import fails with "File format is not supported.". Upstream's Dockerfile copies it too.
- `grist-core: run gVisor sandbox as container uid 0`: the module runs `runsc -rootless`, where only container uid 0 maps to the service user. With `os.getuid()` the sandboxed parser can't read the upload (`PermissionError: [Errno 13]`). Container uid 0 is the service user on the host, so no extra privileges.
- `nixosTests.grist: test file import`: new subtest importing a CSV via `POST /api/docs` and reading the rows back.

Tested: built `grist-core` with these changes and ran it unprivileged with `GRIST_SANDBOX_FLAVOR=gvisor`, `GVISOR_FLAGS="-rootless -platform=ptrace"`; the CSV import from the new subtest succeeds and runs inside `runsc`. I couldn't run the VM test locally (no KVM).

- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] Tested basic functionality of all binary files
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

cc @sinavir

---
GitHub: https://github.com/NixOS/nixpkgs/pull/568446
base-commit: a11fc849ac1c10eb124b2c85a370055cb218112d
