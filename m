From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mautrix-telegram: fix crash and unbreak default-python build
Date: Thu, 16 Jul 2026 23:45:39 +0000
Message-ID: <542747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542747
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests]
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test]
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files: `mautrix-telegram --help`
      exits 0 (previously crashed at import). Built and verified with the
      **default python3 (3.14)**.
- [x] Fits [CONTRIBUTING.md].
- [x] Follows the [automation/AI policy] — commit carries an `Assisted-by:` trailer.

## Notes for reviewers

- **Verified in production**: the equivalent change was deployed on a home
  server (NixOS, default python3.14) and confirmed working — Telegram
  message bridging operates normally.
- `overrideAttrs { disabled = false; }` does *not* work, since `disabled` is
  baked into `drvPath` via `extendDerivation`; the fork must be built
  standalone.
- `setuptools` was intentionally left in `dependencies` (no longer needed for
  `pkg_resources`, but harmless) to keep the change minimal.

---

*This PR description was drafted with LLM assistance (opencode / glm-5.2) and reviewed by the submitter.*

---
GitHub: https://github.com/NixOS/nixpkgs/pull/542747
base-commit: 1e78637806c14b81a1e8dccadf00be7e93dda457
