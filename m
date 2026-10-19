From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv: preserve audit-tmpdir classifier failures
Date: Mon, 19 Oct 2026 06:32:53 +0000
Message-ID: <575856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575856
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When the background `auditTmpdir` classifier exits abnormally, the hook currently waits only for its two FIFO handlers. A build can therefore succeed after the classifier crashes and its scan stops early. The classifier pipeline can also lose a failed `find` status when its final descriptor-close command succeeds.

Capture and wait for the classifier, preserve its pipeline status with `pipefail`, wait for both handlers, and remove FIFO scratch before returning a failure. Set `LC_ALL=C` only in the classifier subshell so file-signature reads remain bytewise without changing the caller locale. This avoids the default-locale restoration path implicated in the observed Darwin Bash crashes.

Eight original native crash reports matched the Bash classifier process and its locale-restoration stack. In a bounded comparison over the eight original output trees, the original hook crashed twice; all eight classifier-scoped C-locale variants passed. The final combined hook also passed an uninstrumented scan of all eight trees. These finite runs support the scoped mitigation; they do not establish a general Bash/macOS fix.

Validation on the exact five staged source files:
- The new `pkgs/test/stdenv/audit-tmpdir.nix` driver built and passed on x86_64-linux (sandbox enabled) and aarch64-darwin, using registered tools and no substitutions.
- The fixture checks classifier exit 73 under direct and conditional callers, failed `find` exit 41, child/FIFO cleanup, unchanged caller locale, and safe/unsafe Unicode wrapper handling.
- The final hook scanned all eight original Darwin output trees successfully with the original Bash 5.3p3 and an unset parent locale.
- Shell syntax, Nix parsing, and `git diff --check` passed; a separate source review found no consequential defect. The full stdenv suite and production adoption have not been run.

This draft was prepared with OpenAI Codex and Luna subagents. Code changes, test fixtures, and this description used that assistance; validation used the actual Nix test driver and separately reviewed fixtures.

This targets `staging` because the default stdenv hook change causes broad rebuilds.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/575856
base-commit: 170037d5e14ceb81212a4628a91bbf2ce5149c46
