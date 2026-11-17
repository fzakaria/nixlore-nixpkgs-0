From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.twisted: 26.4.0 -> 26.10.0
Date: Tue, 17 Nov 2026 17:02:17 +0000
Message-ID: <589582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589582
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/twisted/twisted/blob/twisted-26.10.0/NEWS.rst

Fixes CVE-2026-83813, CVE-2023-44487, CVE-2026-115778, CVE-2026-115775, CVE-2026-115877, CVE-2026-115774 and CVE-2026-115776.

- Drops the pyOpenSSL patch, included upstream (twisted/twisted#12661).
- Skips `OpenSSHClientForwardingTests` and `OpenSSHClientRekeyTests`: in 26.10.0, `ConchServerSetupMixin.skip = None` overrides the "no ssh client" skip through the MRO, so they run and crash without `ssh` in the sandbox.
- Notable removals: `IProcessProtocol` must provide `processExited`, `twisted.names.client.ThreadedResolver`, `dns.Message` class attributes, `twisted.web.client._makeGetterFactory`.

Built and tested (twisted, scrapy, pytest-twisted, testfixtures) on x86_64-linux with this commit applied on master, as staging was not cached. Draft until `nixpkgs-review` has run. Should be backported to staging-26.11.

## Things done

- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.
- [x] Follows the automation/AI policy.
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See nixpkgs-review usage.
  - [ ] Package tests at `passthru.tests`.
  - [ ] NixOS tests in nixos/tests.
  - [ ] Tests in lib/tests or pkgs/test for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

Description drafted with Claude Code (Claude Opus 5.5), reviewed by me.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/589582
base-commit: 208752937e5a485366eea543ad0f7a035abbf48a
