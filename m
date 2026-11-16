From: "jbiel" <jbiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] phpExtensions.datadog_trace: 1.26.2 -> 1.27.2; use packaged libddwaf
Date: Mon, 16 Nov 2026 19:14:44 +0000
Message-ID: <589127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589127
X-GitHub-Login: jbiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates ddtrace to [1.27.2](https://github.com/DataDog/dd-trace-php/releases/tag/1.27.2), links against packaged libddwaf 2.2.0, and replaces the bundled-library CMake build with LLVM tools for AppSec archive isolation.

Assisted by Codex (GPT-6).

## Things done

- Built on platform:
  - [x] x86_64-linux: `nix-build -A phpExtensions.datadog_trace --no-out-link`
- Tested:
  - [x] PHP 8.5 extension loading, CLI root span, and HTTP server span.
  - [x] Shared linkage resolves to packaged libddwaf 2.2.0.
  - [ ] Full AppSec protection (not established).
  - [ ] [Multi-platform affected-package review](https://github.com/jbiel/nixpkgs-review-gha/actions/runs/43944034420) (pending).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/589127
base-commit: 89cdf63ce9147c6da4b6cebedf0f9a9bd3ce7a09
