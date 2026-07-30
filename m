From: "barrelful" <barrelful@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stirling-pdf: 2.10.1 -> 2.14.2
Date: Thu, 30 Jul 2026 17:19:18 +0000
Message-ID: <547458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547458
X-GitHub-Login: barrelful
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

- Update Stirling-PDF from 2.10.1 to 2.14.2.
- Remove `fix-cargo-lock.patch`: v2.14.2's committed Cargo lockfile already contains the previously missing `windows-core` entry.
- Follow upstream's Tauri relocation from `frontend/src-tauri` to `frontend/editor/src-tauri`.
- Build the desktop variant with upstream's core flavor (`DISABLE_ADDITIONAL_FEATURES=true`).
- Clear an erroneous executable-stack flag from jpdfium's bundled x86_64 `libicudata.so.74`, including the copy embedded in the Spring Boot JAR.
- Unset Nix's `system` derivation variable during tests so Spring does not bind `x86_64-linux` as the application's nested `system` configuration object.
- Disable Tauri updater artifact generation for the Nixpkgs desktop build because the upstream private signing key is intentionally unavailable.

Three individual tests are skipped because their contracts require network facilities intentionally absent from the Nix sandbox:

- `ConfigControllerTest.resolveFrontendUrl_fallsThroughOnLoopbackHost`
- `ConfigControllerTest.resolveFrontendUrl_usesActualPortWhenServerPortIsEphemeral`
- `S3ClientsTest.validateEndpointHost_publicAwsHost_passes`

The first two require a non-loopback network interface; the third performs a real DNS lookup. The rest of the Gradle test suite remains enabled.

Supersedes #508765.
Closes #523283

## Validation

- `git diff --check`
- `nixfmt --check pkgs/by-name/st/stirling-pdf/package.nix`
- `jq empty pkgs/by-name/st/stirling-pdf/deps.json`
- `nix-build -A stirling-pdf`
- `nix-build -A stirling-pdf-desktop`
- Launched `result/bin/Stirling-PDF` and queried `/api/v1/info/status`; received HTTP 200 with `{"version":"2.14.2","status":"UP"}`.
- Confirmed the installed server and desktop JAR manifests report `Implementation-Version: 2.14.2`.
- Confirmed the installed x86_64 jpdfium ICU library has a non-executable `GNU_STACK` (`RW`, not `RWE`).

## Automation disclosure

The package changes and this pull request summary were prepared with assistance from OpenCode using GPT-5.6 Sol, then manually reviewed and validated with the commands and runtime checks listed above.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/547458
base-commit: 584b9b1a800068d635a6519c5b25d38dac8a1b49
